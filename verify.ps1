<#
.SYNOPSIS
  Verify a VODKA Continued release archive against the project's SHA256SUMS.txt.

.DESCRIPTION
  Compares the SHA-256 hash of a downloaded archive with the entry for that file
  in SHA256SUMS.txt from the same official release page (GTA Hub or CodeFloe).
  Downloads nothing, extracts nothing, and never disables antivirus or SmartScreen.

  Exit codes: 0 = match, 1 = mismatch, 2 = usage error, missing file, or no entry.

.PARAMETER Archive
  Path to the downloaded archive, e.g. vodka-continued-win64.zip or
  vodka-continued-linux-x86_64.tar.gz.

.PARAMETER SumsFile
  Path to SHA256SUMS.txt. Defaults to SHA256SUMS.txt in the same folder as the archive.

.EXAMPLE
  .\verify.ps1 .\vodka-continued-win64.zip

.EXAMPLE
  .\verify.ps1 .\vodka-continued-win64.zip .\releases\SHA256SUMS.txt
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Archive,

    [Parameter(Position = 1)]
    [string]$SumsFile
)

$ErrorActionPreference = 'Stop'

function Fail([string]$Message, [int]$Code) {
    Write-Host "FAIL: $Message" -ForegroundColor Red
    exit $Code
}

if (-not (Test-Path -LiteralPath $Archive -PathType Leaf)) {
    Fail "Archive not found: $Archive" 2
}
$archiveItem = Get-Item -LiteralPath $Archive
$archiveName = $archiveItem.Name

if (-not $SumsFile) {
    $SumsFile = Join-Path $archiveItem.DirectoryName 'SHA256SUMS.txt'
}
if (-not (Test-Path -LiteralPath $SumsFile -PathType Leaf)) {
    Fail "Checksum file not found: $SumsFile. Download it from the same release page as the archive." 2
}

$expected = $null
foreach ($line in (Get-Content -LiteralPath $SumsFile)) {
    # sha256sum format: <64 hex chars>  <filename>, or "<hash> *<filename>" for binary mode.
    if ($line -match '^\s*([0-9A-Fa-f]{64})\s+\*?(.+?)\s*$') {
        $listedName = [System.IO.Path]::GetFileName($Matches[2])
        if ($listedName -ieq $archiveName) {
            $expected = $Matches[1].ToUpperInvariant()
            break
        }
    }
}
if (-not $expected) {
    Fail "No entry for '$archiveName' in $SumsFile. Make sure both files come from the same release page." 2
}

$actual = (Get-FileHash -LiteralPath $archiveItem.FullName -Algorithm SHA256).Hash.ToUpperInvariant()

Write-Host "Archive:  $archiveName"
Write-Host "Expected: $expected"
Write-Host "Actual:   $actual"

if ($actual -eq $expected) {
    Write-Host "OK: SHA-256 matches. Safe to extract." -ForegroundColor Green
    exit 0
}

Fail "SHA-256 MISMATCH. Delete this archive and download again from GTA Hub or CodeFloe. Do not extract it, and do not disable antivirus or SmartScreen to run it." 1
