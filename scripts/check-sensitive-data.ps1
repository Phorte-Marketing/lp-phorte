<#
.SYNOPSIS
  Revisão de segurança do repositório lp-phorte (ou de uma pasta) antes de commitar ou enviar.

.DESCRIPTION
  Procura chaves e tokens, credenciais atribuídas em texto, webhooks, chaves privadas, formulários RD Station de
  produção embutidos, CPF válido, e-mails nominais, arquivos sensíveis, arquivos acima de 50 MB e pastas de material
  interno. Nunca imprime o valor encontrado: mostra só arquivo, linha, regra e uma máscara (4 primeiros caracteres).

  Códigos de saída: 0 = sem BLOQUEIOS (pode haver AVISOS) · 1 = há BLOQUEIOS · 2 = erro de uso.

.PARAMETER Caminho
  Pasta a revisar. Padrão: a raiz do repositório (a pasta acima de scripts\).

.PARAMETER ApenasAlteracoes
  Examina só os arquivos alterados em relação ao HEAD e os novos não ignorados (o que entraria no próximo commit).
  Sem esta chave examina o repositório inteiro (arquivos rastreados e novos não ignorados).

.PARAMETER Saida
  Opcional: grava o relatório em Markdown neste arquivo (também sem valores).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -ApenasAlteracoes
  powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Saida relatorio.md
#>
param(
    [string]$Caminho,
    [switch]$ApenasAlteracoes,
    [string]$Saida
)
$ErrorActionPreference = 'Stop'

if (-not $Caminho) { $Caminho = Split-Path -Parent $PSScriptRoot }
if (-not (Test-Path -LiteralPath $Caminho -PathType Container)) {
    Write-Host "Pasta não encontrada: $Caminho" -ForegroundColor Red
    exit 2
}
$raiz = (Resolve-Path -LiteralPath $Caminho).Path.TrimEnd('\')

$pastasIgnoradas = '\\(\.git|\.t3-worktrees|node_modules|\.next|__pycache__|\.playwright-cli|\.visual-review)(\\|$)'
$extTexto = '\.(html?|css|m?js|cjs|jsx?|tsx?|json|md|txt|ya?ml|xml|svg|csv|php|py|ps1|sh|ini|conf|toml|env|example|sample|liquid)$'
$maxTextoBytes = 5MB
$maxArquivoBytes = 50MB
$placeholder = '(?i)(seu[_-]|sua[_-]|exemplo|example|xxxx|your[_-]|changeme|placeholder|<[^>]+>|\*{4,}|\.{4,}|token_aqui|aqui)'
$emailsGenericos = '^(contato|atendimento|secretaria|posgraduacao|pos|graduacao|inscricoes|matricula|comercial|marketing|suporte|ouvidoria|dpo|privacidade|lgpd|cursos|cursoslivres|info|admissao|financeiro|comunicacao|noreply|no-reply|nome|seuemail|fale[a-z]*)([._-][a-z0-9._-]*)?$'
$dominiosFicticios = '(^|\.)(exemplo|example|email|seudominio|dominio|teste|provedor)\.(com|com\.br|org|net)$'

function Mascarar([string]$v) {
    if ([string]::IsNullOrEmpty($v)) { return '' }
    if ($v.Length -le 8) { return '****' }
    return $v.Substring(0, 4) + '…(' + $v.Length + ' car.)'
}

function CpfValido([string]$cpf) {
    $d = ($cpf -replace '\D', '')
    if ($d.Length -ne 11) { return $false }
    if ($d -match '^(\d)\1{10}$') { return $false }
    foreach ($n in 9, 10) {
        $soma = 0
        for ($i = 0; $i -lt $n; $i++) { $soma += [int][string]$d[$i] * ($n + 1 - $i) }
        $dig = ($soma * 10) % 11
        if ($dig -eq 10) { $dig = 0 }
        if ($dig -ne [int][string]$d[$n]) { return $false }
    }
    return $true
}

# Regras de texto. Sev: BLOQUEIA ou AVISO. Ignorar: linhas que casam são descartadas (falsos positivos conhecidos).
$regras = @(
    @{ Id = 'AWS-KEY'; Sev = 'BLOQUEIA'; Re = '\bAKIA[0-9A-Z]{16}\b'; Msg = 'Chave de acesso AWS.' },
    @{ Id = 'GITHUB-TOKEN'; Sev = 'BLOQUEIA'; Re = '\bgh[pousr]_[A-Za-z0-9]{30,}\b|\bgithub_pat_[A-Za-z0-9_]{20,}\b'; Msg = 'Token do GitHub.' },
    @{ Id = 'SLACK-TOKEN'; Sev = 'BLOQUEIA'; Re = '\bxox[abprs]-[A-Za-z0-9-]{10,}\b'; Msg = 'Token do Slack.' },
    @{ Id = 'LLM-KEY'; Sev = 'BLOQUEIA'; Re = '\bsk-(?:proj-|ant-)?[A-Za-z0-9_-]{32,}\b'; Msg = 'Chave de API de modelo de IA.' },
    @{ Id = 'PRIVATE-KEY'; Sev = 'BLOQUEIA'; Re = 'BEGIN (?:RSA |EC |OPENSSH |DSA |PGP )?PRIVATE KEY'; Msg = 'Chave privada.' },
    @{ Id = 'WEBHOOK'; Sev = 'BLOQUEIA'; Re = 'hooks\.slack\.com/services/|discord(?:app)?\.com/api/webhooks/|hooks\.zapier\.com/hooks/catch/'; Msg = 'URL de webhook (quem a tem pode enviar dados).' },
    @{ Id = 'JWT'; Sev = 'BLOQUEIA'; Re = '\beyJ[A-Za-z0-9_-]{15,}\.eyJ[A-Za-z0-9_-]{15,}\.[A-Za-z0-9_-]{10,}'; Msg = 'JWT. Confirme se é público; se não, é credencial.' },
    @{ Id = 'CREDENCIAL'; Sev = 'BLOQUEIA'; Re = '(?i)\b(api[_-]?key|apikey|secret|client[_-]?secret|access[_-]?token|refresh[_-]?token|private[_-]?token|passwd|password|senha|authorization)\b["'']?\s*[:=]\s*["''][^"'']{12,}["'']'; Msg = 'Credencial atribuída em texto.'; Ignorar = 'cdn\.elementor\.com/a11y' },
    @{ Id = 'TOKEN-NA-URL'; Sev = 'BLOQUEIA'; Re = '(?i)[?&](token|auth_token|api_key|access_token|private_token)=[A-Za-z0-9._-]{16,}'; Msg = 'Token na URL (inclui token privado do RD Station).'; Ignorar = 'cdn\.elementor\.com/a11y' },
    @{ Id = 'RD-PRIVADO'; Sev = 'BLOQUEIA'; Re = '(?i)(rdstation|api\.rd\.services)[^\r\n]{0,80}(client_secret|private[_-]?token|api[_-]?key)'; Msg = 'Chave de integração do RD Station.' },
    @{ Id = 'GOOGLE-KEY'; Sev = 'AVISO'; Re = '\bAIza[0-9A-Za-z_-]{35}\b'; Msg = 'Chave do Google. Só pode ficar se for de navegador, restrita por referência HTTP e a APIs específicas.' },
    @{ Id = 'RD-FORM-PRODUCAO'; Sev = 'AVISO'; Re = 'new\s+RDStationForms\s*\('; Msg = 'Formulário RD Station real embutido: em página pública qualquer pessoa pode enviar leads de verdade. Em protótipo use placeholder.' }
)
$reRegra = @{}
foreach ($r in $regras) { $reRegra[$r.Id] = [regex]::new($r.Re, [System.Text.RegularExpressions.RegexOptions]::Compiled) }
$reCpf = [regex]::new('\b\d{3}\.\d{3}\.\d{3}-\d{2}\b')
$reEmail = [regex]::new('[A-Za-z0-9._%+-]+@([A-Za-z0-9.-]+\.[A-Za-z]{2,})')

$achados = New-Object System.Collections.Generic.List[object]
function Add-Achado($sev, $regra, $arq, $linha, $msg, $valor) {
    $achados.Add([pscustomobject]@{ Sev = $sev; Regra = $regra; Arquivo = $arq; Linha = $linha; Msg = $msg; Valor = (Mascarar $valor) })
}

# Em repositório Git, examina o que o Git conhece (rastreados e novos não ignorados): é o que entra em commit.
$usouGit = $false
$dentroGit = $false
try { $dentroGit = ((& git -C $raiz rev-parse --is-inside-work-tree 2>$null) -eq 'true') } catch { }
if ($dentroGit) {
    $usouGit = $true
    if ($ApenasAlteracoes) {
        $lista = @(& git -C $raiz -c core.quotepath=false diff --name-only HEAD --relative) +
                 @(& git -C $raiz -c core.quotepath=false ls-files --others --exclude-standard)
    }
    else {
        $lista = @(& git -C $raiz -c core.quotepath=false ls-files --cached --others --exclude-standard)
    }
    $arquivos = @($lista | Where-Object { $_ } | Sort-Object -Unique |
        ForEach-Object { Join-Path $raiz ($_ -replace '/', '\') } |
        Where-Object { (Test-Path -LiteralPath $_ -PathType Leaf) -and ($_ -notmatch $pastasIgnoradas) } |
        ForEach-Object { Get-Item -LiteralPath $_ -Force })
}
elseif ($ApenasAlteracoes) {
    Write-Host 'A chave -ApenasAlteracoes exige um repositório Git.' -ForegroundColor Red
    exit 2
}
else {
    $arquivos = @(Get-ChildItem -LiteralPath $raiz -Recurse -File -Force -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch $pastasIgnoradas })
}

# O Windows pode devolver o caminho em forma curta (8.3) na raiz e longa nos itens: calcule a raiz pela forma dos itens.
$raizItens = $raiz
$primeiro = Get-ChildItem -LiteralPath $raiz -Force -ErrorAction SilentlyContinue | Select-Object -First 1
if ($primeiro) { $raizItens = (Split-Path -Parent $primeiro.FullName).TrimEnd('\') }
if ($arquivos.Count -gt 0 -and -not $arquivos[0].FullName.StartsWith($raizItens, [System.StringComparison]::OrdinalIgnoreCase)) { $raizItens = $raiz }

$pastasInternasVistas = @{}
foreach ($f in $arquivos) {
    $rel = $f.FullName.Substring($raizItens.Length + 1)

    # 1. Tamanho
    if ($f.Length -gt $maxArquivoBytes) {
        Add-Achado 'BLOQUEIA' 'ARQUIVO-GRANDE' $rel 0 ('Arquivo de {0:N0} MB: acima de 50 MB não entra em commit nem em anexo.' -f ($f.Length / 1MB)) ''
    }

    # 2. Nome sensível
    $nome = $f.Name
    if ($nome -match '(?i)^\.env(\.(example|sample|template))$') {
        Add-Achado 'AVISO' 'ENV-EXEMPLO' $rel 0 'Arquivo de exemplo de ambiente: confira que traz só nomes de variáveis, sem valores.' ''
    }
    elseif ($nome -match '(?i)^\.env(\.|$)|\.(pem|key|p12|pfx|jks|keystore|sqlite3?|sql|har|bak)$|^id_(rsa|dsa|ecdsa|ed25519)|^wp-config|^credentials|\.htpasswd$|^secrets?\.|^sftp|^\.npmrc$') {
        Add-Achado 'BLOQUEIA' 'ARQUIVO-SENSIVEL' $rel 0 'Nome de arquivo que costuma conter segredo ou dados.' ''
    }

    # 3. Pastas de material interno
    if ($rel -match '(?i)(^|\\)(clickup-attachments[^\\]*|[^\\]*takeout[^\\]*|[^\\]*-001|canva-exports)(\\|$)') {
        $pasta = ($Matches[0]).Trim('\')
        if (-not $pastasInternasVistas.ContainsKey($pasta)) {
            $pastasInternasVistas[$pasta] = $true
            Add-Achado 'AVISO' 'MATERIAL-INTERNO' $rel 0 "Pasta '$pasta' parece exportação de anexo, Drive ou Canva: briefing e material interno não devem ir a repositório público." ''
        }
    }

    # 4. Conteúdo de texto
    if ($f.FullName -eq $PSCommandPath) { continue }   # este script contém os próprios padrões
    if ($f.Extension -notmatch $extTexto -and $nome -notmatch '(?i)^\.env') { continue }
    if ($f.Length -gt $maxTextoBytes) { continue }
    try { $linhas = [System.IO.File]::ReadAllLines($f.FullName) } catch { continue }

    for ($i = 0; $i -lt $linhas.Length; $i++) {
        $linha = $linhas[$i]
        if ($linha.Length -lt 8) { continue }

        foreach ($r in $regras) {
            $m = $reRegra[$r.Id].Match($linha)
            if (-not $m.Success) { continue }
            if ($r.Ignorar -and $linha -match $r.Ignorar) { continue }
            if ($r.Id -in 'CREDENCIAL', 'TOKEN-NA-URL' -and $m.Value -match $placeholder) { continue }
            Add-Achado $r.Sev $r.Id $rel ($i + 1) $r.Msg $m.Value
        }

        foreach ($m in $reCpf.Matches($linha)) {
            if (CpfValido $m.Value) { Add-Achado 'BLOQUEIA' 'CPF' $rel ($i + 1) 'CPF com dígito verificador válido: dado pessoal.' $m.Value }
        }

        foreach ($m in $reEmail.Matches($linha)) {
            $dominio = $m.Groups[1].Value.ToLower()
            $local = ($m.Value.Substring(0, $m.Value.IndexOf('@'))).ToLower()
            if ($dominio -match $dominiosFicticios) { continue }
            if ($local -match $emailsGenericos) { continue }
            Add-Achado 'AVISO' 'EMAIL-NOMINAL' $rel ($i + 1) 'E-mail que parece de pessoa (não é caixa institucional genérica).' $m.Value
        }
    }
}

# Relatório
$bloqueios = @($achados | Where-Object { $_.Sev -eq 'BLOQUEIA' })
$avisos = @($achados | Where-Object { $_.Sev -eq 'AVISO' })

$out = New-Object System.Collections.Generic.List[string]
$out.Add("# Revisão de segurança")
$out.Add("")
$out.Add("- Pasta: ``$raiz``")
$modo = if ($ApenasAlteracoes) { 'só alterações em relação ao HEAD' } elseif ($usouGit) { 'repositório inteiro (rastreados e novos não ignorados)' } else { 'pasta inteira' }
$out.Add("- Modo: $modo")
$out.Add("- Arquivos examinados: $($arquivos.Count)")
$out.Add("- Bloqueios: $($bloqueios.Count) · Avisos: $($avisos.Count)")
$out.Add("- Valores encontrados não aparecem no relatório (só uma máscara).")
$out.Add("")
foreach ($grupo in @(@('BLOQUEIOS (corrija antes de anexar, commitar ou enviar)', $bloqueios), @('AVISOS (decida e registre)', $avisos))) {
    if ($grupo[1].Count -eq 0) { continue }
    $out.Add("## $($grupo[0])")
    $out.Add("")
    foreach ($a in ($grupo[1] | Sort-Object Regra, Arquivo, Linha)) {
        $pos = if ($a.Linha -gt 0) { "$($a.Arquivo):$($a.Linha)" } else { $a.Arquivo }
        $val = if ($a.Valor) { " · valor: $($a.Valor)" } else { '' }
        $out.Add("- [$($a.Regra)] $pos · $($a.Msg)$val")
    }
    $out.Add("")
}
if ($achados.Count -eq 0) { $out.Add("Nenhuma ocorrência.") }

$texto = $out -join "`r`n"
Write-Host $texto
if ($Saida) { [System.IO.File]::WriteAllText($Saida, $texto, (New-Object System.Text.UTF8Encoding($true))) }

if ($bloqueios.Count -gt 0) {
    Write-Host "`nREVISÃO BLOQUEADA: $($bloqueios.Count) ocorrência(s)." -ForegroundColor Red
    exit 1
}
Write-Host "`nSem bloqueios. Avisos: $($avisos.Count)." -ForegroundColor Green
exit 0
