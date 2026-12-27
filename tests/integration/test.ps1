param([ValidateSet('xelatex','lualatex')][string]$Engine='xelatex',[string]$Template='all',[string]$Output='.build')
$ErrorActionPreference='Stop'
$root=(Get-Item (Join-Path $PSScriptRoot '../..')).FullName
$pdfinfo = Get-Command pdfinfo -ErrorAction SilentlyContinue
$pdftotext = Get-Command pdftotext -ErrorAction SilentlyContinue
if(-not $pdfinfo -or -not $pdftotext){
 throw 'Integration tests require pdfinfo and pdftotext from Poppler.'
}
$resolvedOutput = if ([IO.Path]::IsPathRooted($Output)) { $Output } else { Join-Path $root $Output }
& (Join-Path $root 'scripts/build.ps1') -Engine $Engine -Template $Template -Output $resolvedOutput
if($LASTEXITCODE -ne 0){exit $LASTEXITCODE}
foreach($name in @('report','letter','beamer','poster')){
 if($Template -ne 'all' -and $Template -ne $name){continue}
 $pdf=Join-Path $resolvedOutput "$name/main.pdf"; $log=Join-Path $resolvedOutput "$name/main.log"
 if(!(Test-Path $pdf)){throw "$name PDF missing"}
 $info=& pdfinfo $pdf; if(!($info -match '^Pages:\s+[1-9]')){throw "$name PDF has no pages"}
 & pdftotext $pdf (Join-Path $resolvedOutput "$name/main.txt")
 if(Select-String $log -Pattern 'LaTeX Error|Undefined control sequence|Package .+ Error' -Quiet){throw "$name log contains an error"}
 $baseline=(Get-Content (Join-Path $root 'tests/baseline/pages.txt') | Where-Object { $_ -like "$name|*" } | ForEach-Object { $_.Split('|')[1] })
 if($baseline -and $info -notmatch "Pages:\s+$baseline\s*$"){throw "$name page count changed"}
 $expected=(Get-Content (Join-Path $root 'tests/baseline/text.txt') | Where-Object { $_ -like "$name|*" } | ForEach-Object { $_.Substring($name.Length+1) })
 if($expected -and -not ((Get-Content (Join-Path $resolvedOutput "$name/main.txt") -Raw) -like "*$expected*")){throw "$name extracted text changed"}
}
