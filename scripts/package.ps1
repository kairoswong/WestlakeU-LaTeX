param([string]$Version, [switch]$OverleafOnly, [switch]$Ctan)
$ErrorActionPreference = 'Stop'
$Root = (Get-Item (Join-Path $PSScriptRoot '..')).FullName
if (-not $Version) {
    $Version = (Select-String (Join-Path $Root 'CHANGELOG.md') -Pattern '^## \[v([^]]+)\]' | Select-Object -First 1).Matches.Groups[1].Value
}
if (-not $Version) { throw 'Cannot determine version from CHANGELOG.md' }
$Dist = Join-Path $Root 'dist'
Remove-Item $Dist -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force (Join-Path $Dist 'overleaf'), (Join-Path $Dist 'ctan') | Out-Null

function New-FullZip([string]$Destination) {
    $staging = Join-Path $env:TEMP ("westlakeu-package-" + [guid]::NewGuid())
    New-Item -ItemType Directory $staging | Out-Null
    Get-ChildItem $Root -Force | Where-Object { $_.Name -notin @('.git','.build','.lua-test','dist','output','__pycache__') } |
        Copy-Item -Destination $staging -Recurse -Force
    Compress-Archive -Path (Join-Path $staging '*') -DestinationPath $Destination -Force
    Remove-Item $staging -Recurse -Force
}

if (-not $OverleafOnly) { New-FullZip (Join-Path $Dist "westlakeu-latex-v$Version.zip") }
foreach ($template in @('report','beamer','poster','letter','note')) {
    $templateDir = Join-Path $Root "src/$template"
    $stage = Join-Path $Dist "_overleaf/$template"
    New-Item -ItemType Directory -Force $stage, (Join-Path $stage 'assets') | Out-Null
    Copy-Item (Join-Path $Root 'assets/*') (Join-Path $stage 'assets') -Recurse -Force -Exclude '*.pyc'
    $figures = Join-Path $templateDir 'figures'
    if (Test-Path -LiteralPath $figures -PathType Container) {
        Copy-Item -LiteralPath $figures -Destination $stage -Recurse -Force
    }
    Get-ChildItem (Join-Path $Root 'style') -File |
        Where-Object { $_.Extension -in @('.sty','.cls') } |
        ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $stage -Force }
    Get-ChildItem -LiteralPath $templateDir -File |
        Where-Object { $_.Extension -in @('.tex','.bib') } | ForEach-Object {
            (Get-Content -LiteralPath $_.FullName -Raw -Encoding utf8).Replace('../../style/','').Replace('../../assets','assets') |
                Set-Content (Join-Path $stage $_.Name) -Encoding utf8
        }
    Compress-Archive -Path (Join-Path $stage '*') -DestinationPath (Join-Path $Dist "overleaf/$template.zip") -Force
}
if ($Ctan -or -not $OverleafOnly) { New-FullZip (Join-Path $Dist 'ctan/westlakeu.zip') }
Get-FileHash (Get-ChildItem $Dist -Filter '*.zip' -Recurse) -Algorithm SHA256 |
    ForEach-Object { "$($_.Hash)  $($_.Path.Substring($Dist.Length + 1))" } |
    Set-Content (Join-Path $Dist 'checksums-sha256.txt')
Remove-Item (Join-Path $Dist '_overleaf') -Recurse -Force
