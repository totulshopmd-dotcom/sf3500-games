# SF3500 TreeFrogUI Ports installer
# Downloads official port archives from the latest upstream release.
# This installs ports only. It does not install or replace TreeFrogUI firmware.

$ErrorActionPreference = "Stop"

$repo = "tzubertowski/TreeFrogUI_PortsCollection"
$apiUrl = "https://api.github.com/repos/$repo/releases/latest"
$headers = @{ "User-Agent" = "SF3500-Games-Installer" }

Write-Host ""
Write-Host "SF3500 - TreeFrogUI Ports installer" -ForegroundColor Cyan
Write-Host "This script adds ports to an existing TreeFrogUI SD card."
Write-Host "It does NOT install firmware or format the card."
Write-Host ""

$sdRoot = Read-Host "Introdu calea radacinii cardului SD (exemplu: E:\)"
$sdRoot = $sdRoot.Trim().Trim('"')
$sdRoot = [System.IO.Path]::GetFullPath($sdRoot)

if (-not (Test-Path -LiteralPath $sdRoot -PathType Container)) {
    throw "Calea nu exista: $sdRoot"
}

$romsPath = Join-Path $sdRoot "roms"
if (-not (Test-Path -LiteralPath $romsPath -PathType Container)) {
    Write-Warning "Nu gasesc directorul roms. Verifica daca ai selectat cardul TreeFrogUI corect."
    $answer = Read-Host "Continui oricum? Scrie DA pentru confirmare"
    if ($answer -ne "DA") {
        Write-Host "Operatie anulata."
        exit 0
    }
}

$existingPorts = Join-Path $romsPath "ports"
if (Test-Path -LiteralPath $existingPorts -PathType Container) {
    Write-Warning "Exista deja roms\ports. Fisierele cu acelasi nume pot fi inlocuite."
    $answer = Read-Host "Continui si permit inlocuirea fisierelor existente? Scrie DA"
    if ($answer -ne "DA") {
        Write-Host "Operatie anulata."
        exit 0
    }
}

Write-Host ""
Write-Host "Alege arhivele:"
Write-Host "1 - Numai jocuri standalone (fara date suplimentare)"
Write-Host "2 - Numai porturi care necesita date de joc"
Write-Host "3 - Ambele arhive"
$choice = Read-Host "Selectie (1/2/3)"

if ($choice -notin @("1", "2", "3")) {
    throw "Selectie invalida."
}

Write-Host "Verific ultima versiune publicata..."
$release = Invoke-RestMethod -Uri $apiUrl -Headers $headers
Write-Host "Versiune detectata: $($release.tag_name)"

$wantedNames = @()
if ($choice -eq "1" -or $choice -eq "3") {
    $wantedNames += "TreeFrogUI-Ports-standalone.zip"
}
if ($choice -eq "2" -or $choice -eq "3") {
    $wantedNames += "TreeFrogUI-Ports-requiring-game-data.zip"
}

$selectedAssets = @()
foreach ($name in $wantedNames) {
    $asset = $release.assets | Where-Object { $_.name -eq $name } | Select-Object -First 1
    if (-not $asset) {
        throw "Arhiva $name nu a fost gasita in release-ul $($release.tag_name). Nu continui cu o arhiva presupusa."
    }
    $selectedAssets += $asset
}

$tempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("SF3500-Ports-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tempDir | Out-Null

try {
    foreach ($asset in $selectedAssets) {
        $zipPath = Join-Path $tempDir $asset.name
        Write-Host ""
        Write-Host "Descarc $($asset.name)..."
        Invoke-WebRequest -Uri $asset.browser_download_url -Headers $headers -OutFile $zipPath

        if (-not (Test-Path -LiteralPath $zipPath) -or (Get-Item -LiteralPath $zipPath).Length -lt 1024) {
            throw "Arhiva descarcata pare incompleta: $($asset.name)"
        }

        if ($asset.digest -and $asset.digest -match '^sha256:(.+)$') {
            $expectedHash = $Matches[1].ToLowerInvariant()
            $actualHash = (Get-FileHash -LiteralPath $zipPath -Algorithm SHA256).Hash.ToLowerInvariant()
            if ($actualHash -ne $expectedHash) {
                throw "Verificarea SHA-256 a esuat pentru $($asset.name). Arhiva nu va fi extrasa."
            }
        }

        Write-Host "Extrag in $sdRoot ..."
        Expand-Archive -LiteralPath $zipPath -DestinationPath $sdRoot -Force
    }

    $portsPath = Join-Path $romsPath "ports"
    if (Test-Path -LiteralPath $portsPath -PathType Container) {
        Write-Host ""
        Write-Host "Directorul roms\ports exista. Verifica pe consola meniul Games -> Ports."
    } else {
        Write-Warning "Nu gasesc roms\ports dupa extragere. Verifica structura arhivei si calea cardului."
    }

    Write-Host ""
    Write-Host "Instalarea arhivelor selectate s-a incheiat."
    Write-Host "Ejecteaza cardul in siguranta inainte sa-l scoti."
    Write-Host "Unele jocuri necesita fisiere de date separate; consulta CATALOG.md."
}
finally {
    if (Test-Path -LiteralPath $tempDir) {
        Remove-Item -LiteralPath $tempDir -Recurse -Force
    }
}
