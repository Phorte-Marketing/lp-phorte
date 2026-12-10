<#
.SYNOPSIS
  Monta a pasta da vitrine: só o que precisa ir ao ar (páginas e os arquivos que elas usam), sem material interno.

.DESCRIPTION
  Copia, dos arquivos que o Git rastreia, só as categorias de campanha e as extensões de site. Ficam de fora: copy,
  referências, pacotes Elementor e de implementação, documentação, skills, scripts, PHP, exportações de ClickUp,
  Drive e Canva, arquivos compactados, Markdown (exceto IDENTIDADE.md, que o verificador usa) e arquivos acima do
  limite. Acrescenta robots.txt, _headers (cabeçalho X-Robots-Tag no Cloudflare Pages) e a meta "noindex" nas páginas,
  para que buscadores não indexem os protótipos.

  É uma lista do que ENTRA (não do que sai): pasta ou tipo de arquivo novo fica fora até alguém incluí-lo aqui.

  Saída: 0 = vitrine montada · 2 = erro de uso.

.PARAMETER Destino
  Pasta onde montar. Padrão: "lp-phorte-vitrine" na pasta temporária. Se já existir, precisa ter sido criada por
  este script (arquivo marcador .vitrine-lp-phorte); senão o script para sem apagar nada.

.PARAMETER LimiteMB
  Arquivos a partir deste tamanho ficam fora da vitrine (padrão 25 MB, o limite por arquivo do Cloudflare Pages).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\montar-vitrine.ps1
  powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Caminho $env:TEMP\lp-phorte-vitrine -SemGit
#>
param(
    [string]$Destino,
    [int]$LimiteMB = 25
)
$ErrorActionPreference = 'Stop'

$raiz = Split-Path -Parent $PSScriptRoot
$sep = [System.IO.Path]::DirectorySeparatorChar
if (-not $Destino) { $Destino = Join-Path ([System.IO.Path]::GetTempPath()) 'lp-phorte-vitrine' }
$marcador = '.vitrine-lp-phorte'

# O que entra: categorias de campanha + índice da raiz, e só extensões de site.
$incluir = '^(Graduacao|Pos|Cursos-Livres|USCS|politicas|faq|_marca|_design-system)/|^index\.html$'
$extensoes = '(?i)\.(html?|css|m?js|json|webp|png|jpe?g|gif|svg|avif|ico|woff2?|ttf|otf|eot|pdf|mp4|webm|vtt)$'
# Pastas que nunca entram, em qualquer nível.
$excluir = '(?i)(^|/)(copy|referencias|references|elementor|implementacao|docs|docs e base|rascunhos|tests?|node_modules|workspace-support|canva-exports|output|wordpress|clickup-attachments[^/]*|[^/]*takeout[^/]*|[^/]*-001)/'

# Destino: só apaga o que este script criou.
if (Test-Path -LiteralPath $Destino) {
    if (-not (Test-Path -LiteralPath (Join-Path $Destino $marcador))) {
        Write-Host "A pasta $Destino já existe e não foi criada por este script. Escolha outro -Destino." -ForegroundColor Red
        exit 2
    }
    Remove-Item -LiteralPath $Destino -Recurse -Force
}
New-Item -ItemType Directory -Path $Destino -Force | Out-Null
$Destino = (Resolve-Path -LiteralPath $Destino).Path
[System.IO.File]::WriteAllText((Join-Path $Destino $marcador), "Gerada por scripts/montar-vitrine.ps1`n")

# Arquivos rastreados (nomes em UTF-8 também no Windows PowerShell 5.1).
$codificacaoAnterior = [Console]::OutputEncoding
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }
$rastreados = @(& git -C $raiz -c core.quotepath=false ls-files -s)
try { [Console]::OutputEncoding = $codificacaoAnterior } catch { }
if ($LASTEXITCODE -ne 0 -or $rastreados.Count -eq 0) {
    Write-Host 'Não foi possível listar os arquivos do Git.' -ForegroundColor Red
    exit 2
}

$limiteBytes = [int64]$LimiteMB * 1MB
$cont = [ordered]@{ copiados = 0; foraDasCategorias = 0; pastaInterna = 0; tipoNaoPublicado = 0; linkSimbolico = 0; grandes = 0; naoEncontrados = 0 }
$grandes = New-Object System.Collections.Generic.List[string]
$naoEncontrados = New-Object System.Collections.Generic.List[string]
$bytes = [int64]0

foreach ($linha in $rastreados) {
    $partes = $linha -split "`t", 2
    $modo = ($partes[0] -split ' ')[0]
    $p = $partes[1]
    if ($p -notmatch $incluir) { $cont.foraDasCategorias++; continue }
    if ($p -match $excluir) { $cont.pastaInterna++; continue }
    if ($p -notmatch $extensoes -and $p -notmatch '(^|/)IDENTIDADE\.md$') { $cont.tipoNaoPublicado++; continue }
    if ($modo -eq '120000') { $cont.linkSimbolico++; continue }

    $origem = Join-Path $raiz ($p -replace '/', $sep)
    if (-not (Test-Path -LiteralPath $origem -PathType Leaf)) { $cont.naoEncontrados++; $naoEncontrados.Add($p); continue }
    $tam = (Get-Item -LiteralPath $origem -Force).Length
    if ($tam -ge $limiteBytes) { $cont.grandes++; $grandes.Add(('{0} ({1:N0} MB)' -f $p, ($tam / 1MB))); continue }

    $alvo = Join-Path $Destino ($p -replace '/', $sep)
    $pasta = Split-Path -Parent $alvo
    if (-not (Test-Path -LiteralPath $pasta)) { New-Item -ItemType Directory -Path $pasta -Force | Out-Null }
    Copy-Item -LiteralPath $origem -Destination $alvo -Force
    $cont.copiados++
    $bytes += $tam
}

# Buscadores: robots.txt e meta noindex em cada página que ainda não tem meta robots.
[System.IO.File]::WriteAllText((Join-Path $Destino 'robots.txt'), "User-agent: *`nDisallow: /`n")
# Cloudflare Pages lê _headers: o cabeçalho vale também para PDF, imagem e página sem <head>.
[System.IO.File]::WriteAllText((Join-Path $Destino '_headers'), "/*`n  X-Robots-Tag: noindex, nofollow`n  Referrer-Policy: same-origin`n  X-Content-Type-Options: nosniff`n")
# A inserção é feita nos bytes (Latin-1 mapeia cada byte para um caractere e volta igual): o resto do arquivo fica
# idêntico, seja qual for a codificação. Ordem: depois de <head>, senão depois de <html>, senão depois do doctype,
# senão no início (fragmento: o navegador põe a meta no <head> implícito). Uma meta robots existente sem "noindex"
# (cópia de página de produção com "index, follow") não impede a nossa: vale a mais restritiva.
$latin1 = [System.Text.Encoding]::GetEncoding(28591)
$meta = '<meta name="robots" content="noindex, nofollow">'
$pontos = @([regex]'(?i)<head(\s[^>]*)?>', [regex]'(?i)<html(\s[^>]*)?>', [regex]'(?i)<!doctype[^>]*>')
$semNoindex = 0
Get-ChildItem -LiteralPath $Destino -Recurse -File | Where-Object { $_.Extension -match '(?i)^\.html?$' } | ForEach-Object {
    $dados = [System.IO.File]::ReadAllBytes($_.FullName)
    if ($dados.Length -ge 2 -and (($dados[0] -eq 0xFF -and $dados[1] -eq 0xFE) -or ($dados[0] -eq 0xFE -and $dados[1] -eq 0xFF))) { $semNoindex++; return }
    $html = $latin1.GetString($dados)
    if ($html -match '(?i)<meta[^>]+name\s*=\s*["'']?robots["'']?[^>]*noindex') { return }
    $feito = $false
    foreach ($re in $pontos) {
        if ($re.IsMatch($html)) { $html = $re.Replace($html, { param($m) $m.Value + $meta }, 1); $feito = $true; break }
    }
    if (-not $feito) {
        $bom = [string][char]0xEF + [char]0xBB + [char]0xBF
        if ($html.StartsWith($bom)) { $html = $bom + $meta + "`n" + $html.Substring(3) } else { $html = $meta + "`n" + $html }
    }
    [System.IO.File]::WriteAllBytes($_.FullName, $latin1.GetBytes($html))
}

# Relatório
$out = New-Object System.Collections.Generic.List[string]
$out.Add('# Vitrine montada')
$out.Add('')
$out.Add("- Destino: ``$Destino``")
$out.Add(('- Arquivos publicados: {0:N0} ({1:N1} MB)' -f $cont.copiados, ($bytes / 1MB)))
$out.Add("- Fora das categorias publicadas: $($cont.foraDasCategorias) · pastas internas: $($cont.pastaInterna) · tipo não publicado: $($cont.tipoNaoPublicado) · links simbólicos: $($cont.linkSimbolico)")
$out.Add("- Acima de $LimiteMB MB (fora): $($cont.grandes) · não encontrados: $($cont.naoEncontrados) · páginas sem noindex (UTF-16): $semNoindex")
foreach ($g in $grandes) { $out.Add("  - grande: $g") }
foreach ($n in $naoEncontrados) { $out.Add("  - não encontrado: $n") }
$texto = $out -join "`n"
Write-Host $texto
if ($env:GITHUB_ACTIONS -eq 'true' -and $env:GITHUB_STEP_SUMMARY) {
    [System.IO.File]::AppendAllText($env:GITHUB_STEP_SUMMARY, $texto + "`n`n", (New-Object System.Text.UTF8Encoding($false)))
}
exit 0
