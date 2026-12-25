param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$RepoUrl   = "https://github.com/NeverSinkDev/NeverSink-Filter-for-PoE2.git"
$RepoDir   = Join-Path (Split-Path -Parent $PSScriptRoot) "NeverSink-Filter-for-PoE2"
$TargetDir = Join-Path ([Environment]::GetFolderPath("MyDocuments")) "My Games\Path of Exile 2"
$LogFile   = Join-Path $PSScriptRoot "filter-update.log"

function Write-Log($Message) {
    $line = "[{0}] {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Message
    Add-Content -Path $LogFile -Value $line
    Write-Output $line
}

function Get-FilterVersion($FilePath) {
    if (-not (Test-Path $FilePath)) { return $null }
    $match = Select-String -Path $FilePath -Pattern "^#\s*VERSION:\s*(.+)$" | Select-Object -First 1
    if ($match) { return $match.Matches[0].Groups[1].Value.Trim() }
    return $null
}

try {
    if (-not (Test-Path (Join-Path $RepoDir ".git"))) {
        Write-Log "Cloning NeverSink PoE2 filter repository..."
        git clone --depth 1 $RepoUrl $RepoDir | Out-Null
    } else {
        git -C $RepoDir fetch --depth 1 origin | Out-Null
        git -C $RepoDir reset --hard origin/HEAD | Out-Null
    }

    if (-not (Test-Path $TargetDir)) {
        New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
    }

    $srcSample = Join-Path $RepoDir "NeverSink's filter 2 - 1-REGULAR.filter"
    $dstSample = Join-Path $TargetDir "NeverSink's filter 2 - 1-REGULAR.filter"
    $repoVer   = Get-FilterVersion $srcSample
    $instVer   = Get-FilterVersion $dstSample
    $srcHash   = (Get-FileHash $srcSample -Algorithm SHA256).Hash
    $dstHash   = if (Test-Path $dstSample) { (Get-FileHash $dstSample -Algorithm SHA256).Hash } else { $null }

    if ($Force -or ($srcHash -ne $dstHash)) {
        $copied = Copy-Item -Path (Join-Path $RepoDir "*.filter") -Destination $TargetDir -Force -PassThru
        Write-Log "Updated $($copied.Count) NeverSink PoE2 filters (v$instVer -> v$repoVer) in $TargetDir"
    } else {
        Write-Log "NeverSink PoE2 filters already up to date (v$repoVer)"
    }
} catch {
    Write-Log "ERROR: $($_.Exception.Message)"
    exit 1
}
