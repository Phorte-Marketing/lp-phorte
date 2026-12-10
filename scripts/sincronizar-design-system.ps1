<#
.SYNOPSIS
  Copia o design system para o lp-phorte: _design-system/ (kit-html) e _marca/ (logos oficiais).

.DESCRIPTION
  O design system (repositório Phorte-Marketing/Pos-Phorte-Design-System) é a fonte. Este script lê uma referência
  do Git desse repositório, sem depender do que estiver solto na pasta, e regrava:

  - _design-system/  ← kit-html/ (DESIGN.md, phorte-design-system.html, descricao-da-marca.txt, logos/)
  - _marca/          ← public/logos/ e um LOGOS.md gerado de app/styleguide/fundacao/logotipos/dados.ts
  - scripts/paleta-design-system.txt ← as cores citadas em kit-html/DESIGN.md (usada pelo verificador)

  _marca/uscs/ não vem do design system e é preservada.

.PARAMETER Origem
  Pasta do repositório do design system. Padrão: C:\dev\phorte\site-phorte\design-system-faculdade-phorte.

.PARAMETER Ref
  Referência do Git a copiar. Padrão: origin/main.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\sincronizar-design-system.ps1
  powershell -ExecutionPolicy Bypass -File .\scripts\sincronizar-design-system.ps1 -Ref fix/kit-html-logo-branco
#>
param(
    [string]$Origem = 'C:\dev\phorte\site-phorte\design-system-faculdade-phorte',
    [string]$Ref = 'origin/main'
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot

& git -C $Origem rev-parse --verify --quiet "$Ref^{commit}" *> $null
if ($LASTEXITCODE -ne 0) { Write-Host "Referência não encontrada em ${Origem}: $Ref" -ForegroundColor Red; exit 2 }
$commit = (& git -C $Origem rev-parse --short "$Ref").Trim()

$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ('ds-sync-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp | Out-Null
try {
    $zip = Join-Path $tmp 'ds.zip'
    & git -C $Origem archive --format=zip -o $zip $Ref kit-html public/logos app/styleguide/fundacao/logotipos/dados.ts
    if ($LASTEXITCODE -ne 0) { Write-Host 'git archive falhou (a referência tem kit-html/ e public/logos/?).' -ForegroundColor Red; exit 2 }
    Expand-Archive -LiteralPath $zip -DestinationPath $tmp

    $utf8 = New-Object System.Text.UTF8Encoding($false)
    $aviso = 'Cópia gerada por scripts/sincronizar-design-system.ps1 a partir de Pos-Phorte-Design-System (versão em _design-system/ORIGEM.txt). Não edite aqui: corrija no design system e rode o script de novo.'

    # _design-system/
    $dsDestino = Join-Path $repo '_design-system'
    if (Test-Path -LiteralPath $dsDestino) { Remove-Item -LiteralPath $dsDestino -Recurse -Force }
    New-Item -ItemType Directory -Path $dsDestino | Out-Null
    foreach ($item in 'DESIGN.md', 'phorte-design-system.html', 'descricao-da-marca.txt', 'logos') {
        Copy-Item -LiteralPath (Join-Path $tmp "kit-html\$item") -Destination $dsDestino -Recurse
    }
    $leia = @(
        '# Design system (cópia para agentes)', '',
        $aviso, '',
        '1. Leia primeiro `DESIGN.md`: tokens de cor, tipografia (Poppins), espaçamento e regras de contraste.',
        '2. Abra `phorte-design-system.html` (cerca de 130 KB) só quando faltar detalhe de um componente.',
        '3. Logos: use `_marca/` (todas as versões oficiais) e o guia `_marca/LOGOS.md`. Nunca recrie um logo.'
    )
    [System.IO.File]::WriteAllText((Join-Path $dsDestino 'LEIA-ME.md'), ($leia -join "`n") + "`n", $utf8)
    # Origem por conteúdo (hash da árvore no Git): não muda quando a mesma versão passa de uma branch para a main.
    $versoes = @('# Versão do design system copiada (hash do conteúdo no Git do Pos-Phorte-Design-System).')
    foreach ($c in 'kit-html', 'public/logos', 'app/styleguide/fundacao/logotipos/dados.ts') {
        $versoes += ('{0} {1}' -f (& git -C $Origem rev-parse "${Ref}:$c").Trim(), $c)
    }
    [System.IO.File]::WriteAllText((Join-Path $dsDestino 'ORIGEM.txt'), ($versoes -join "`n") + "`n", $utf8)

    # _marca/ (preserva uscs/)
    $marca = Join-Path $repo '_marca'
    if (-not (Test-Path -LiteralPath $marca)) { New-Item -ItemType Directory -Path $marca | Out-Null }
    Get-ChildItem -LiteralPath $marca -Force | Where-Object { $_.Name -ne 'uscs' } | Remove-Item -Recurse -Force
    Copy-Item -Path (Join-Path $tmp 'public\logos\*') -Destination $marca

    # LOGOS.md a partir de dados.ts
    $dados = [System.IO.File]::ReadAllText((Join-Path $tmp 'app\styleguide\fundacao\logotipos\dados.ts'))
    $reMarca = '(?s)\{\s*nome:\s*''(?<nome>[^'']+)'',\s*descricao:\s*''(?<desc>[^'']+)'''
    $reVersao = '(?s)arquivo:\s*''(?<arq>[^'']+)'',\s*nome:\s*''(?<nome>[^'']+)'',(?:\s*//[^\n]*\n)*\s*uso:\s*''(?<uso>[^'']+)''(?<escuro>\s*,\s*sobreEscuro:\s*true)?'
    $reFalta = '(?s)\{\s*nome:\s*''(?<nome>[^'']+)'',\s*motivo:\s*''(?<motivo>[^'']+)'''
    $eventos = @()
    foreach ($m in [regex]::Matches($dados, $reMarca)) { $eventos += [pscustomobject]@{ I = $m.Index; T = 'marca'; M = $m } }
    foreach ($m in [regex]::Matches($dados, $reVersao)) { $eventos += [pscustomobject]@{ I = $m.Index; T = 'versao'; M = $m } }
    $md = New-Object System.Collections.Generic.List[string]
    $md.Add('# Logos oficiais'); $md.Add('')
    $md.Add($aviso); $md.Add('')
    $md.Add('**Use o arquivo, nunca recrie.** Agente nenhum redesenha, recolore, distorce, recorta ou "moderniza" um logo')
    $md.Add('institucional (Faculdade Phorte, Pós Phorte, Phorte Educacional, USCS, parceiros). Se faltar a versão certa,')
    $md.Add('pare e peça. Versão branca só sobre fundo escuro. O selo e-MEC é obrigatório no rodapé das LPs.'); $md.Add('')
    foreach ($e in ($eventos | Sort-Object I)) {
        if ($e.T -eq 'marca') { if ($md[$md.Count - 1] -ne '') { $md.Add('') }; $md.Add("## $($e.M.Groups['nome'].Value)"); $md.Add(''); $md.Add($e.M.Groups['desc'].Value); $md.Add('') }
        else {
            $escuro = if ($e.M.Groups['escuro'].Success) { ' **Fundo escuro.**' } else { '' }
            $md.Add("- ``$($e.M.Groups['arq'].Value)`` — $($e.M.Groups['nome'].Value): $($e.M.Groups['uso'].Value)$escuro")
        }
    }
    $iFalta = $dados.IndexOf('FALTANDO')
    if ($iFalta -ge 0) {
        $md.Add(''); $md.Add('## O que ainda falta'); $md.Add('')
        foreach ($m in [regex]::Matches($dados.Substring($iFalta), $reFalta)) { $md.Add("- **$($m.Groups['nome'].Value)**: $($m.Groups['motivo'].Value)") }
    }
    $md.Add(''); $md.Add('## USCS'); $md.Add('')
    $md.Add('Os arquivos oficiais da USCS ficam em `uscs/` (não vêm do design system da Phorte).')
    [System.IO.File]::WriteAllText((Join-Path $marca 'LOGOS.md'), ($md -join "`n") + "`n", $utf8)

    $uscs = Join-Path $marca 'uscs'
    if (-not (Test-Path -LiteralPath $uscs)) { New-Item -ItemType Directory -Path $uscs | Out-Null }
    $leiaUscs = Join-Path $uscs 'LEIA-ME.md'
    if (-not (Test-Path -LiteralPath $leiaUscs)) {
        $t = "# Logos da USCS`n`nColoque aqui os SVG oficiais da USCS recebidos do Marketing (o Marcelo tem os arquivos). Nunca recrie nem vetorize por conta própria.`n"
        [System.IO.File]::WriteAllText($leiaUscs, $t, $utf8)
    }

    # Paleta para o verificador
    $cores = [regex]::Matches([System.IO.File]::ReadAllText((Join-Path $tmp 'kit-html\DESIGN.md')), '#([0-9A-Fa-f]{6})\b') |
        ForEach-Object { $_.Groups[1].Value.ToLower() } | Sort-Object -Unique
    $pal = @("# $aviso", '# Cores do design system (hex sem #). Usada pelo verificador na regra COR-FORA-DO-PADRAO.') + $cores
    [System.IO.File]::WriteAllText((Join-Path $PSScriptRoot 'paleta-design-system.txt'), ($pal -join "`n") + "`n", $utf8)

    Write-Host "Design system $commit copiado: _design-system/, _marca/ ($((Get-ChildItem -LiteralPath $marca -File).Count) arquivos) e $($cores.Count) cores na paleta." -ForegroundColor Green
}
finally {
    Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
