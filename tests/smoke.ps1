$ErrorActionPreference = "Stop"

$RepoRoot = (Get-Item (Split-Path -Parent $MyInvocation.MyCommand.Path)).Parent.FullName
$BuildScript = Join-Path $RepoRoot "scripts\build.ps1"
$Templates = @("report", "letter", "beamer", "poster", "note")

if (-not (Get-Command pdfinfo -ErrorAction SilentlyContinue)) {
    throw "pdfinfo not found. Install Poppler and add pdfinfo to PATH."
}

$Failures = 0

foreach ($Template in $Templates) {
    $PdfPath = Join-Path (Join-Path (Join-Path $RepoRoot ".build") $Template) "main.pdf"
    $LogPath = Join-Path (Join-Path (Join-Path $RepoRoot ".build") $Template) "main.log"

    Remove-Item $PdfPath, $LogPath -Force -ErrorAction SilentlyContinue

    try {
        Write-Host "==> Building $Template"
        & $BuildScript $Template
        if ($LASTEXITCODE -ne 0) {
            throw "$Template build failed with exit code $LASTEXITCODE"
        }

        if (-not (Test-Path -LiteralPath $PdfPath -PathType Leaf)) {
            throw "$Template PDF not found at $PdfPath"
        }

        if (-not (Test-Path -LiteralPath $LogPath -PathType Leaf)) {
            throw "$Template log not found at $LogPath"
        }

        $PdfInfoOutput = (& pdfinfo $PdfPath 2>&1) -join "`n"
        if ($LASTEXITCODE -ne 0) {
            throw "pdfinfo failed for $Template"
        }

        $PageMatch = [regex]::Match($PdfInfoOutput, "(?m)^Pages:\s+(\d+)\s*$")
        if (-not $PageMatch.Success -or [int]$PageMatch.Groups[1].Value -le 0) {
            throw "$Template PDF has no pages"
        }

        foreach ($ForbiddenText in @("LaTeX Error", "Undefined control sequence")) {
            if (Select-String -LiteralPath $LogPath -SimpleMatch $ForbiddenText -Quiet) {
                throw "$Template log contains '$ForbiddenText'"
            }
        }

        Write-Host "PASS: $Template ($($PageMatch.Groups[1].Value) pages)"
    }
    catch {
        Write-Host "FAIL: $Template - $($_.Exception.Message)" -ForegroundColor Red
        $Failures++
    }
}

if ($Failures -gt 0) {
    Write-Host "$Failures template(s) failed smoke checks" -ForegroundColor Red
    exit 1
}

Write-Host "All template smoke checks passed." -ForegroundColor Green
