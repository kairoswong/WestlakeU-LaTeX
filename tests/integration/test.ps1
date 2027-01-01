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
foreach($name in @('report','letter','beamer','poster','note')){
 if($Template -ne 'all' -and $Template -ne $name){continue}
 $pdf=Join-Path $resolvedOutput "$name/main.pdf"; $log=Join-Path $resolvedOutput "$name/main.log"
 if(!(Test-Path $pdf)){throw "$name PDF missing"}
 $info=& pdfinfo $pdf; if(!($info -match '^Pages:\s+[1-9]')){throw "$name PDF has no pages"}
 & pdftotext $pdf (Join-Path $resolvedOutput "$name/main.txt")
 if(Select-String $log -Pattern 'LaTeX Error|Undefined control sequence|Package .+ Error' -Quiet){throw "$name log contains an error"}
 $entry = @(Get-Content (Join-Path $root 'tests/baseline.txt') -Encoding UTF8 | Where-Object { $_ -like "$name|*" })
 if ($entry.Count -ne 1) { throw "$name baseline missing or duplicated" }
 $null, $baseline, $expected = $entry[0] -split '\|', 3
 if ($baseline -notmatch '^[1-9][0-9]*$' -or !$expected) { throw "$name baseline invalid" }
 if (-not ($info -match "^Pages:\s+$baseline\s*$")) { throw "$name page count changed" }
 if (-not ((Get-Content (Join-Path $resolvedOutput "$name/main.txt") -Raw) -like "*$expected*")) { throw "$name extracted text changed" }
}
