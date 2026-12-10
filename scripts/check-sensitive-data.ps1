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

.PARAMETER Base
  Examina só os arquivos que mudaram entre esta referência do Git e o HEAD (o que um pull request traz). Usado no CI:
  -Base 'HEAD^1' no commit de merge do PR. Também marca mudanças em áreas sensíveis (CI, scripts, skills, PHP,
  pacotes Elementor) como AVISO.

.PARAMETER SemGit
  Examina a pasta inteira pelo sistema de arquivos, mesmo dentro de um repositório Git (para a pasta da vitrine).

.PARAMETER Rigoroso
  Conferência do agente antes de entregar: imagem fora da regra (WebP até 200 KB) e fonte ou cor fora do design
  system sem IDENTIDADE.md passam de AVISO a BLOQUEIO, e a pasta precisa ter o selo e-MEC em alguma página
  (SEM-EMEC). Na publicação e nos PRs essas regras continuam como aviso.

.PARAMETER Detalhado
  Na varredura completa (repositório ou vitrine), lista cada aviso de padrão visual (imagem, fonte, cor, logo). Sem
  esta chave eles aparecem resumidos por pasta. Nos PRs e no modo -Rigoroso a lista é sempre completa.

.PARAMETER Saida
  Opcional: grava o relatório em Markdown neste arquivo (também sem valores).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -ApenasAlteracoes
  powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Saida relatorio.md
  powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Caminho .\Pos\minha-lp -SemGit -Rigoroso
#>
param(
    [string]$Caminho,
    [switch]$ApenasAlteracoes,
    [string]$Base,
    [switch]$SemGit,
    [switch]$Rigoroso,
    [switch]$Detalhado,
    [string]$Saida
)
$ErrorActionPreference = 'Stop'

if (-not $Caminho) { $Caminho = Split-Path -Parent $PSScriptRoot }
if (-not (Test-Path -LiteralPath $Caminho -PathType Container)) {
    Write-Host "Pasta não encontrada: $Caminho" -ForegroundColor Red
    exit 2
}
$raiz = (Resolve-Path -LiteralPath $Caminho).Path.TrimEnd('\', '/')
$sep = [System.IO.Path]::DirectorySeparatorChar
$modoAlteracoes = [bool]($ApenasAlteracoes -or $Base)

$pastasIgnoradas = '[\\/](\.git|\.t3-worktrees|node_modules|\.next|__pycache__|\.playwright-cli|\.visual-review)([\\/]|$)'

# Domínios de onde páginas podem carregar script, iframe, formulário ou envio de dados sem gerar aviso. Incluir um
# domínio aqui é decisão de segurança, não de design.
$dominiosPermitidos = @()
$arqDominios = Join-Path $PSScriptRoot 'dominios-permitidos.txt'
if (Test-Path -LiteralPath $arqDominios) {
    $dominiosPermitidos = @([System.IO.File]::ReadAllLines($arqDominios) |
        ForEach-Object { ($_ -replace '#.*$', '').Trim().ToLower() } | Where-Object { $_ })
}
# Cores do design system (gerada por scripts/sincronizar-design-system.ps1 a partir de _design-system/DESIGN.md).
$paleta = @{}
$arqPaleta = Join-Path $PSScriptRoot 'paleta-design-system.txt'
if (Test-Path -LiteralPath $arqPaleta) {
    foreach ($l in [System.IO.File]::ReadAllLines($arqPaleta)) {
        $c = ($l -replace '#.*$', '').Trim().ToLower()
        if ($c -match '^[0-9a-f]{6}$') { $paleta[$c] = $true }
    }
}
function DominioPermitido([string]$h) {
    $h = $h.ToLower().TrimEnd('.')
    foreach ($d in $dominiosPermitidos) { if ($h -eq $d -or $h.EndsWith('.' + $d)) { return $true } }
    return $false
}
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

# Regras de código (porta dos fundos). Aplicam-se a páginas e scripts; algumas olham o domínio de destino.
$host_ = '["'']?\s*(?:https?:)?//([A-Za-z0-9.-]+)'
$regrasDominio = @(
    @{ Id = 'SCRIPT-EXTERNO'; Sev = 'AVISO'; Re = '(?i)<script\b[^>]*?\bsrc\s*=\s*' + $host_; Msg = 'Script carregado de domínio fora de scripts/dominios-permitidos.txt: roda com acesso total à página.' },
    @{ Id = 'FORM-EXTERNO'; Sev = 'AVISO'; Re = '(?i)<form\b[^>]*?\baction\s*=\s*' + $host_; Msg = 'Formulário envia dados para domínio fora da lista: risco de captura de dados (phishing).' },
    @{ Id = 'ENVIO-DADOS'; Sev = 'AVISO'; Re = '(?i)(?:\bfetch|sendBeacon|\.open)\s*\(\s*(?:["''][A-Z]+["'']\s*,\s*)?' + $host_; Msg = 'Código envia ou busca dados em domínio fora da lista.' },
    @{ Id = 'IFRAME-EXTERNO'; Sev = 'AVISO'; Re = '(?i)<iframe\b[^>]*?\bsrc\s*=\s*' + $host_; Msg = 'Iframe de domínio fora da lista: confira o que está sendo embutido.' },
    @{ Id = 'REDIRECIONAMENTO'; Sev = 'AVISO'; Re = '(?i)(?:location(?:\.href)?\s*=|location\.(?:replace|assign)\s*\(|http-equiv\s*=\s*["'']?refresh[^>]*?url\s*=)\s*' + $host_; Msg = 'Redireciona o visitante para domínio fora da lista.' },
    @{ Id = 'SRC-DINAMICO'; Sev = 'AVISO'; Re = '(?i)\.src\s*=\s*' + $host_; Msg = 'Código troca um src para domínio fora da lista (pode injetar script).' }
)
foreach ($r in $regrasDominio) { $reRegra[$r.Id] = [regex]::new($r.Re, [System.Text.RegularExpressions.RegexOptions]::Compiled) }

$regrasWeb = @(
    @{ Id = 'JS-PERIGOSO'; Sev = 'BLOQUEIA'; Re = '\beval\s*\(|\bnew\s+Function\s*\(|document\.write\s*\(\s*unescape|(?i)coin-?hive|cryptonight|crypto-?loot|webminer|minero\.cc'; Msg = 'Execução de texto como código (eval/new Function) ou mineração de criptomoeda.' },
    @{ Id = 'JS-OFUSCADO'; Sev = 'AVISO'; Re = '\batob\s*\(|String\.fromCharCode\s*\(\s*\d+\s*(?:,\s*\d+\s*){8,}|(?:\\x[0-9A-Fa-f]{2}){12,}'; Msg = 'Código decodificado em tempo de execução (base64/char codes): confira o que ele faz.' },
    @{ Id = 'RASTREADOR'; Sev = 'AVISO'; Re = '\bGTM-[A-Z0-9]{4,}\b|gtag\(\s*["'']config["'']\s*,\s*["''](?:G|AW|UA)-|fbq\(\s*["'']init|clarity\.ms/tag|static\.hotjar\.com|connect\.facebook\.net'; Msg = 'Rastreamento de produção (GTM/GA/Meta/Clarity/Hotjar) em protótipo: visitas ao protótipo entram nos dados reais.' }
)
foreach ($r in $regrasWeb) { $reRegra[$r.Id] = [regex]::new($r.Re, [System.Text.RegularExpressions.RegexOptions]::Compiled) }
$extWeb = '(?i)\.(html?|m?js|cjs|jsx|tsx?|php|svg|vue|liquid)$'

$reSvgAtivo = [regex]::new('(?i)<script\b|\son[a-z]+\s*=|javascript:')
$rePhpPerigoso = [regex]::new('(?i)\b(?:eval|assert|create_function|shell_exec|exec|system|passthru|popen|proc_open|pcntl_exec|base64_decode|gzinflate|gzuncompress|str_rot13|wp_create_user|wp_insert_user|add_role|move_uploaded_file)\s*\(|set_role\s*\(\s*["'']administrator|\b(?:include|require)(?:_once)?\s*\(?\s*(?:\$_(?:GET|POST|REQUEST|COOKIE)|["'']https?://)')

# Áreas em que uma mudança vai para produção ou muda o comportamento do CI e dos agentes: revisão obrigatória.
$areasSensiveis = '^(\.github/|skills/|AGENTS\.md$|CLAUDE\.md$|\.claude/|\.codex/|\.gitignore$|\.nojekyll$|SECURITY\.md$)|(^|/)(scripts|_tools|elementor|implementacao)/|(^|/)\.gitattributes$'
$extBinario = '(?i)\.(exe|dll|so|dylib|bat|cmd|com|scr|msi|vbs|vbe|wsf|jar|apk|appimage|deb|rpm|lnk|hta|pif|reg)$'
$extScriptLocal = '(?i)\.(ps1|psm1|sh|py|cjs)$'
$extCompactado = '(?i)\.(zip|rar|7z|tar|gz|tgz)$'
$pastasDeScripts = '^(skills/[^/]+/scripts/|\.github/)|(^|/)(scripts|_tools|elementor|implementacao)/'

# Imagens (regra do repositório): raster em WebP, até 200 KB. SVG é permitido.
$extRaster = '(?i)\.(png|jpe?g|gif|bmp|tiff?|avif|heic|webp)$'
$maxImagemBytes = 200KB
$excecaoImagem = '(?i)^(favicon|apple-touch-icon|og-image)'
$pastasOficiais = '^(_marca|_design-system)/'
$extImagemLogo = '(?i)\.(svg|png|jpe?g|gif|webp|avif)$'

# Identidade (fonte e cor): o padrão é Poppins e as cores do design system. Pasta com IDENTIDADE.md é campanha especial.
$fontesPadrao = '^(poppins|inherit|initial|unset|revert|var\(.*|sans-serif|serif|monospace|cursive|fantasy|system-ui|-apple-system|blinkmacsystemfont|ui-sans-serif|ui-monospace|font ?awesome.*|fontawesome.*|material (icons|symbols).*|eicons|dashicons|swiper-icons)$'
$reFontFamily = [regex]::new('(?i)font-family\s*:\s*([^;}{"\r\n]+|"[^"]*"[^;}{\r\n]*)')
$reGoogleFonts = [regex]::new('(?i)fonts\.googleapis\.com/css2?\?[^"''\s>)]*')
$reCor = [regex]::new('(?<=[:\s,(])#([0-9a-fA-F]{8}|[0-9a-fA-F]{6}|[0-9a-fA-F]{3})(?![0-9A-Za-z_-])')
$extIdentidade = '(?i)\.(html?|css)$'
$cacheIdentidade = @{}
function TemIdentidade([string]$pasta) {
    $r = $null
    $p = $pasta
    while ($p -and $p.Length -ge $raiz.Length) {
        if ($cacheIdentidade.ContainsKey($p)) { $r = $cacheIdentidade[$p]; break }
        if (Test-Path -LiteralPath (Join-Path $p 'IDENTIDADE.md')) { $r = $true; break }
        $p = Split-Path -Parent $p
    }
    if ($null -eq $r) { $r = $false }
    $cacheIdentidade[$pasta] = $r
    return $r
}
function CorNeutra([string]$h) { return ($h.Substring(0, 2) -eq $h.Substring(2, 2) -and $h.Substring(2, 2) -eq $h.Substring(4, 2)) }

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
if ($SemGit) { $dentroGit = $false }
if ($dentroGit) {
    $usouGit = $true
    # Saída do git em UTF-8 (nomes com acento) também no Windows PowerShell 5.1.
    $codificacaoAnterior = [Console]::OutputEncoding
    try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }
    if ($Base) {
        & git -C $raiz rev-parse --verify --quiet "$Base^{commit}" *> $null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "Referência de base não encontrada no Git: $Base" -ForegroundColor Red
            exit 2
        }
        $lista = @(& git -C $raiz -c core.quotepath=false diff --name-only --diff-filter=ACMRT --relative $Base HEAD)
    }
    elseif ($ApenasAlteracoes) {
        $lista = @(& git -C $raiz -c core.quotepath=false diff --name-only --diff-filter=ACMRT HEAD --relative) +
                 @(& git -C $raiz -c core.quotepath=false ls-files --others --exclude-standard)
    }
    else {
        $lista = @(& git -C $raiz -c core.quotepath=false ls-files --cached --others --exclude-standard)
    }
    # Links simbólicos no Git (modo 120000) podem expor arquivos de fora da pasta publicada.
    $simbolicos = @(& git -C $raiz -c core.quotepath=false ls-files -s | Where-Object { $_ -match '^120000 ' } |
        ForEach-Object { ($_ -split "`t", 2)[1] })
    try { [Console]::OutputEncoding = $codificacaoAnterior } catch { }

    $lista = @($lista | Where-Object { $_ } | Sort-Object -Unique)
    foreach ($s in $simbolicos) {
        if ($s -and ((-not $modoAlteracoes) -or ($lista -contains $s))) {
            Add-Achado 'AVISO' 'LINK-SIMBOLICO' $s 0 'Link simbólico: a vitrine não o publica; confira para onde aponta.' ''
        }
    }
    $arquivos = New-Object System.Collections.Generic.List[object]
    foreach ($item in $lista) {
        if ($simbolicos -contains $item) { continue }
        $cheio = Join-Path $raiz ($item -replace '/', $sep)
        if ($cheio -match $pastasIgnoradas) { continue }
        if (Test-Path -LiteralPath $cheio -PathType Leaf) { $arquivos.Add((Get-Item -LiteralPath $cheio -Force)) }
        else { Add-Achado 'AVISO' 'NAO-LIDO' $item 0 'O Git lista este arquivo, mas ele não pôde ser aberto (nome com caractere especial ou caminho longo): revise à mão.' '' }
    }
    $arquivos = $arquivos.ToArray()
}
elseif ($modoAlteracoes) {
    Write-Host 'As chaves -ApenasAlteracoes e -Base exigem um repositório Git.' -ForegroundColor Red
    exit 2
}
else {
    $arquivos = @(Get-ChildItem -LiteralPath $raiz -Recurse -File -Force -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch $pastasIgnoradas })
}

# O Windows pode devolver o caminho em forma curta (8.3) na raiz e longa nos itens: calcule a raiz pela forma dos itens.
$raizItens = $raiz
$primeiro = Get-ChildItem -LiteralPath $raiz -Force -ErrorAction SilentlyContinue | Select-Object -First 1
if ($primeiro) { $raizItens = (Split-Path -Parent $primeiro.FullName).TrimEnd('\', '/') }
if ($arquivos.Count -gt 0 -and -not $arquivos[0].FullName.StartsWith($raizItens, [System.StringComparison]::OrdinalIgnoreCase)) { $raizItens = $raiz }

$pastasInternasVistas = @{}
$primeiraPagina = $null
$emecVisto = $false
foreach ($f in $arquivos) {
    $rel = $f.FullName.Substring($raizItens.Length + 1) -replace '\\', '/'

    # 0. Tipo de arquivo e área do repositório
    if ($f.Name -match $extBinario) {
        Add-Achado 'BLOQUEIA' 'EXECUTAVEL' $rel 0 'Executável ou script do Windows: não tem lugar num repositório de páginas estáticas.' ''
    }
    elseif ($f.Name -match $extScriptLocal -and $rel -notmatch $pastasDeScripts) {
        Add-Achado 'AVISO' 'SCRIPT-FORA-DO-LUGAR' $rel 0 'Script (PowerShell, shell, Python, Node) fora de scripts/: confira antes que alguém ou algum agente o execute.' ''
    }
    elseif ($f.Name -match $extCompactado) {
        Add-Achado 'AVISO' 'COMPACTADO' $rel 0 'Arquivo compactado: o conteúdo não é examinado. Descompacte só o necessário ou guarde fora do repositório.' ''
    }
    if ($f.Name -match $extRaster -and $rel -notmatch $pastasOficiais -and $f.Name -notmatch $excecaoImagem) {
        if ($f.Name -notmatch '(?i)\.webp$') {
            Add-Achado 'AVISO' 'IMAGEM-FORMATO' $rel 0 'Imagem fora do formato: converta para WebP com ffmpeg (até 200 KB).' ''
        }
        elseif ($f.Length -gt $maxImagemBytes) {
            Add-Achado 'AVISO' 'IMAGEM-PESADA' $rel 0 ('WebP de {0:N0} KB: o limite é 200 KB. Reduza a dimensão ou a qualidade no ffmpeg.' -f ($f.Length / 1KB)) ''
        }
    }
    if ($f.Name -match '(?i)(logo|marca)' -and $f.Name -match $extImagemLogo -and $rel -notmatch $pastasOficiais) {
        Add-Achado 'AVISO' 'LOGO-FORA-DA-MARCA' $rel 0 'Arquivo de logo fora de _marca/: use o arquivo oficial de _marca/ (parceiro sem arquivo oficial pode ficar).' ''
    }
    if ($f.Length -lt 1024) {
        try { $cabeca = [System.IO.File]::ReadAllText($f.FullName) } catch { $cabeca = '' }
        if ($cabeca.StartsWith('version https://git-lfs.github.com/spec/')) {
            Add-Achado 'AVISO' 'LFS' $rel 0 'Arquivo guardado no Git LFS: o conteúdo real não é examinado aqui e o GitHub Pages não o publica. Material pesado vai para o acervo ou Drive.' ''
        }
    }
    if ($modoAlteracoes) {
        if ($rel -match '(?i)\.php$') {
            Add-Achado 'AVISO' 'PHP-ALTERADO' $rel 0 'Código PHP vai para o WordPress de produção: precisa de revisão do responsável técnico.' ''
        }
        elseif ($rel -match $areasSensiveis) {
            Add-Achado 'AVISO' 'AREA-SENSIVEL' $rel 0 'Muda CI, scripts, skills de agente ou pacote que vai para produção: precisa de revisão do responsável técnico.' ''
        }
    }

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
    if ($rel -match '(?i)(^|/)(clickup-attachments[^/]*|[^/]*takeout[^/]*|[^/]*-001|canva-exports)(/|$)') {
        $pasta = ($Matches[0]).Trim('/')
        if (-not $pastasInternasVistas.ContainsKey($pasta)) {
            $pastasInternasVistas[$pasta] = $true
            Add-Achado 'AVISO' 'MATERIAL-INTERNO' $rel 0 "Pasta '$pasta' parece exportação de anexo, Drive ou Canva: briefing e material interno não devem ir a repositório público." ''
        }
    }

    # 4. Conteúdo de texto
    # Este script contém os próprios padrões (no CI ele roda de outra pasta, por isso também o caminho relativo).
    if ($f.FullName -eq $PSCommandPath -or $rel -eq 'scripts/check-sensitive-data.ps1') { continue }
    if ($f.Extension -notmatch $extTexto -and $nome -notmatch '(?i)^\.env') { continue }
    if ($f.Length -gt $maxTextoBytes) {
        if ($f.Name -match $extWeb) { Add-Achado 'AVISO' 'NAO-LIDO' $rel 0 'Página ou script acima de 5 MB: o conteúdo não foi examinado.' '' }
        continue
    }
    try { $linhas = [System.IO.File]::ReadAllLines($f.FullName) } catch { continue }
    $ehWeb = $f.Name -match $extWeb
    $ehSvg = $f.Name -match '(?i)\.svg$'
    $ehPhp = $f.Name -match '(?i)\.php$'
    $ehPagina = $f.Name -match '(?i)\.html?$'
    if ($ehPagina -and -not $primeiraPagina) { $primeiraPagina = $rel }
    if ($ehPagina -and -not $emecVisto -and ($linhas -match '(?i)\be-?mec').Count -gt 0) { $emecVisto = $true }
    $checaIdentidade = ($f.Name -match $extIdentidade) -and ($rel -notmatch $pastasOficiais) -and -not (TemIdentidade $f.DirectoryName)
    $fontesFora = @{}; $linhaFonte = 0
    $coresFora = @{}; $linhaCor = 0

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

        if ($ehWeb) {
            foreach ($r in $regrasDominio) {
                foreach ($m in $reRegra[$r.Id].Matches($linha)) {
                    $dest = $m.Groups[1].Value
                    if (DominioPermitido $dest) { continue }
                    Add-Achado $r.Sev $r.Id $rel ($i + 1) "$($r.Msg) Domínio: $dest." ''
                }
            }
            foreach ($r in $regrasWeb) {
                $m = $reRegra[$r.Id].Match($linha)
                if ($m.Success) { Add-Achado $r.Sev $r.Id $rel ($i + 1) $r.Msg '' }
            }
        }
        if ($ehSvg -and $reSvgAtivo.IsMatch($linha)) {
            Add-Achado 'BLOQUEIA' 'SVG-ATIVO' $rel ($i + 1) 'SVG com script, evento (on...) ou javascript: — imagem que executa código.' ''
        }
        if ($ehPhp -and $rePhpPerigoso.IsMatch($linha)) {
            Add-Achado 'BLOQUEIA' 'PHP-PERIGOSO' $rel ($i + 1) 'PHP com função típica de porta dos fundos (execução de comando, eval, decodificação, criação de usuário/administrador, include remoto).' ''
        }

        if ($checaIdentidade) {
            $familias = @()
            foreach ($m in $reFontFamily.Matches($linha)) { $familias += (($m.Groups[1].Value -split ',')[0]) }
            foreach ($m in $reGoogleFonts.Matches($linha)) {
                foreach ($fm in [regex]::Matches($m.Value, '(?i)family=([^&:;]+)')) { $familias += ([uri]::UnescapeDataString($fm.Groups[1].Value) -replace '\+', ' ') }
            }
            foreach ($fam in $familias) {
                $n = ($fam -replace '!important', '').Trim().Trim('"', "'").Trim().ToLower()
                if (-not $n -or $n -match $fontesPadrao) { continue }
                if (-not $fontesFora.ContainsKey($n)) { $fontesFora[$n] = $true; if (-not $linhaFonte) { $linhaFonte = $i + 1 } }
            }
            if ($paleta.Count -gt 0) {
                foreach ($m in $reCor.Matches($linha)) {
                    $h = $m.Groups[1].Value.ToLower()
                    if ($h.Length -eq 3) { $h = -join ($h.ToCharArray() | ForEach-Object { "$_$_" }) }
                    $h = $h.Substring(0, 6)
                    if ($paleta.ContainsKey($h) -or (CorNeutra $h)) { continue }
                    if (-not $coresFora.ContainsKey($h)) { $coresFora[$h] = $true; if (-not $linhaCor) { $linhaCor = $i + 1 } }
                }
            }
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
    if ($fontesFora.Count -gt 0) {
        Add-Achado 'AVISO' 'FONTE-FORA-DO-PADRAO' $rel $linhaFonte ("Fonte diferente de Poppins sem IDENTIDADE.md na pasta: $(@($fontesFora.Keys | Sort-Object) -join ', '). Use Poppins ou registre a campanha especial em IDENTIDADE.md.") ''
    }
    if ($coresFora.Count -gt 0) {
        $amostra = @($coresFora.Keys | Sort-Object | Select-Object -First 6 | ForEach-Object { "#$_" }) -join ', '
        Add-Achado 'AVISO' 'COR-FORA-DO-PADRAO' $rel $linhaCor ("$($coresFora.Count) cor(es) fora do design system sem IDENTIDADE.md na pasta (ex.: $amostra). Use os tokens do design system ou registre a campanha especial em IDENTIDADE.md.") ''
    }
}

# Conferência do agente: regras de padrão viram bloqueio, e a LP precisa do selo e-MEC (decisão Q43).
if ($Rigoroso -and $primeiraPagina -and -not $emecVisto) {
    Add-Achado 'BLOQUEIA' 'SEM-EMEC' $primeiraPagina 0 'Nenhuma página da pasta tem o selo e-MEC: na Phorte use _marca/emec-selo.svg no rodapé, com o link para a consulta oficial.' ''
}
if ($Rigoroso) {
    foreach ($a in $achados) {
        if ($a.Regra -in 'IMAGEM-FORMATO', 'IMAGEM-PESADA', 'FONTE-FORA-DO-PADRAO', 'COR-FORA-DO-PADRAO') { $a.Sev = 'BLOQUEIA' }
    }
}

# Relatório
$bloqueios = @($achados | Where-Object { $_.Sev -eq 'BLOQUEIA' })
$avisos = @($achados | Where-Object { $_.Sev -eq 'AVISO' })

# Varredura completa: os avisos de padrão visual (centenas em LPs antigas) saem resumidos por pasta.
$regrasPadrao = 'IMAGEM-FORMATO', 'IMAGEM-PESADA', 'FONTE-FORA-DO-PADRAO', 'COR-FORA-DO-PADRAO', 'LOGO-FORA-DA-MARCA'
$resumir = (-not $modoAlteracoes) -and (-not $Rigoroso) -and (-not $Detalhado)
$avisosPadrao = @()
if ($resumir) {
    $avisosPadrao = @($avisos | Where-Object { $_.Regra -in $regrasPadrao })
    $avisos = @($avisos | Where-Object { $_.Regra -notin $regrasPadrao })
}

$out = New-Object System.Collections.Generic.List[string]
$out.Add("# Revisão de segurança")
$out.Add("")
$out.Add("- Pasta: ``$raiz``")
$modo = if ($Base) { "só o que mudou em relação a $Base" } elseif ($ApenasAlteracoes) { 'só alterações em relação ao HEAD' } elseif ($usouGit) { 'repositório inteiro (rastreados e novos não ignorados)' } else { 'pasta inteira' }
if ($Rigoroso) { $modo += ' · rigoroso (conferência do agente)' }
$out.Add("- Modo: $modo")
$out.Add("- Arquivos examinados: $($arquivos.Count)")
$out.Add("- Bloqueios: $($bloqueios.Count) · Avisos: $($avisos.Count + $avisosPadrao.Count)")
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
if ($avisosPadrao.Count -gt 0) {
    $out.Add("## PADRÃO VISUAL (avisos resumidos por pasta; detalhes com -Detalhado)")
    $out.Add("")
    $out.Add("| Pasta | Imagem fora do formato | WebP acima de 200 KB | Fonte | Cor | Logo fora de _marca/ |")
    $out.Add("| --- | --- | --- | --- | --- | --- |")
    $porPasta = $avisosPadrao | Group-Object {
        $partes = $_.Arquivo -split '/'
        if ($partes.Count -le 1) { '(raiz)' } elseif ($partes.Count -eq 2) { $partes[0] } else { $partes[0] + '/' + $partes[1] }
    } | Sort-Object Name
    foreach ($g in $porPasta) {
        $c = @{}; foreach ($r in $regrasPadrao) { $c[$r] = @($g.Group | Where-Object { $_.Regra -eq $r }).Count }
        $out.Add("| ``$($g.Name)`` | $($c['IMAGEM-FORMATO']) | $($c['IMAGEM-PESADA']) | $($c['FONTE-FORA-DO-PADRAO']) | $($c['COR-FORA-DO-PADRAO']) | $($c['LOGO-FORA-DA-MARCA']) |")
    }
    $out.Add("")
}
if ($achados.Count -eq 0) { $out.Add("Nenhuma ocorrência.") }

$texto = $out -join "`r`n"
Write-Host $texto
if ($Saida) { [System.IO.File]::WriteAllText($Saida, $texto, (New-Object System.Text.UTF8Encoding($true))) }

# No GitHub Actions: relatório no resumo da execução e cada achado marcado no arquivo do PR.
if ($env:GITHUB_ACTIONS -eq 'true') {
    if ($env:GITHUB_STEP_SUMMARY) {
        [System.IO.File]::AppendAllText($env:GITHUB_STEP_SUMMARY, ($out -join "`n") + "`n", (New-Object System.Text.UTF8Encoding($false)))
    }
    function Escapar([string]$s, [switch]$Propriedade) {
        $s = $s -replace '%', '%25' -replace "`r", '%0D' -replace "`n", '%0A'
        if ($Propriedade) { $s = $s -replace ':', '%3A' -replace ',', '%2C' }
        return $s
    }
    foreach ($a in @($bloqueios) + @($avisos)) {
        $tipo = if ($a.Sev -eq 'BLOQUEIA') { 'error' } else { 'warning' }
        $props = "file=$(Escapar $a.Arquivo -Propriedade)"
        if ($a.Linha -gt 0) { $props += ",line=$($a.Linha)" }
        $props += ",title=$(Escapar $a.Regra -Propriedade)"
        Write-Host "::$tipo $props::$(Escapar $a.Msg)"
    }
}

if ($bloqueios.Count -gt 0) {
    Write-Host "`nREVISÃO BLOQUEADA: $($bloqueios.Count) ocorrência(s)." -ForegroundColor Red
    exit 1
}
Write-Host "`nSem bloqueios. Avisos: $($avisos.Count + $avisosPadrao.Count)." -ForegroundColor Green
exit 0
