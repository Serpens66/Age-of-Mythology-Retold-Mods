#requires -Version 5.1
[CmdletBinding()]
param(
    [string]$InstallRoot,
    [string]$CryBarPath,
    [string]$OutputRoot,
    [string]$SourceRoot
)

$ErrorActionPreference = 'Stop'
if (!$SourceRoot) { $SourceRoot = $PSScriptRoot }

if (!$InstallRoot) {
    $steam = (Get-ItemProperty 'HKCU:\Software\Valve\Steam' -Name SteamPath -ErrorAction SilentlyContinue).SteamPath
    $libraries = @($steam)
    if ($steam) {
        $libraryFile = Join-Path $steam 'steamapps/libraryfolders.vdf'
        if (Test-Path -LiteralPath $libraryFile) {
            $libraries += [regex]::Matches([IO.File]::ReadAllText($libraryFile), '(?m)^\s*"path"\s*"([^"]+)"') |
                ForEach-Object { $_.Groups[1].Value.Replace('\\', '\') }
        }
    }
    foreach ($library in $libraries | Where-Object { $_ } | Select-Object -Unique) {
        $manifest = Join-Path $library 'steamapps/appmanifest_1934680.acf'
        if (!(Test-Path -LiteralPath $manifest)) { continue }
        $directory = [regex]::Match([IO.File]::ReadAllText($manifest), '(?m)^\s*"installdir"\s*"([^"]+)"').Groups[1].Value
        if ($directory) {
            $candidate = Join-Path $library "steamapps/common/$directory"
            if (Test-Path -LiteralPath (Join-Path $candidate 'AoMRT_s.exe')) {
                $InstallRoot = $candidate
                break
            }
        }
    }
    if (!$InstallRoot) { $InstallRoot = (Read-Host 'Retold installation folder').Trim('"') }
}
$archive = Join-Path $InstallRoot 'game/data/Data.bar'
if (!(Test-Path -LiteralPath $archive -PathType Leaf)) { throw "Retold Data.bar not found at $archive" }

if (!$CryBarPath) {
    $CryBarPath = (Get-Command crybar.exe -ErrorAction SilentlyContinue).Source
}
if (!$CryBarPath) {
    $cache = Join-Path $env:LOCALAPPDATA 'SerpUI-Tools/crybar-1.3.20'
    $CryBarPath = Join-Path $cache 'crybar.exe'
    if (!(Test-Path -LiteralPath $CryBarPath -PathType Leaf)) {
        $null = New-Item -ItemType Directory -Path $cache -Force
        $zip = Join-Path $cache ('crybar-' + [guid]::NewGuid().ToString('N') + '.zip')
        try {
            Write-Host 'Downloading CryBar CLI 1.3.20 from its official GitHub release.'
            Invoke-WebRequest 'https://github.com/CryShana/CryBarEditor/releases/download/1.3.20/CryBar.Cli-1.3.20.zip' -OutFile $zip -TimeoutSec 60 -UseBasicParsing
            if ((Get-FileHash -LiteralPath $zip).Hash -ne '473BC537149803C793597ED3313914FFA8AECE631ED83DE477E28BCF09A4514F') {
                throw 'The downloaded CryBar ZIP did not match the official SHA-256.'
            }
            Expand-Archive -LiteralPath $zip -DestinationPath $cache -Force
        } finally {
            if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip }
        }
    }
}
$CryBarPath = (Resolve-Path -LiteralPath $CryBarPath).Path

Write-Host "Reading $archive"
$archiveHash = (Get-FileHash -LiteralPath $archive).Hash
$listing = & $CryBarPath bar list $archive --json
if ($LASTEXITCODE -ne 0) { throw 'CryBar could not list Data.bar.' }
$entries = @(($listing -join [Environment]::NewLine | ConvertFrom-Json).Path)
$tables = @($entries | Where-Object { $_ -match '^strings/[^/]+/string_table\.txt$' })
$languages = @($tables | ForEach-Object { $_.Split('/')[1] } | Sort-Object)
if (!$languages.Count) { throw 'Data.bar contains no recognized language tables.' }
Write-Host "Extracting $($languages.Count) language tables."

$stage = New-Item -ItemType Directory -Path (Join-Path ([IO.Path]::GetTempPath()) ('SerpUI-Data-' + [guid]::NewGuid().ToString('N')))
try {
    $data = New-Item -ItemType Directory -Path (Join-Path $stage.FullName 'game/data')
    $wanted = @($entries | Where-Object {
        $_ -match '^gameplay/(?:powers|proto|aotg_proto|ages|unit_type_data)\.xml\.XMB$|^gameplay/god_powers/[^/]+\.godpowers\.XMB$|^gameplay/tactics/[^/]+\.tactics\.XMB$'
    }) + $tables
    & $CryBarPath bar export $archive @wanted -o $data.FullName --decompress --convert --quiet
    if ($LASTEXITCODE -ne 0) { throw 'CryBar could not export the Godpower data.' }
    foreach ($entry in $wanted) {
        $file = Join-Path $data.FullName ($entry -replace '\.XMB$', '')
        if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing exported file: $entry" }
    }
    if ((Get-FileHash -LiteralPath $archive).Hash -ne $archiveHash) { throw 'Data.bar changed during export. Try again after Steam finishes updating.' }

    $build = @{ InstallRoot = $InstallRoot; SnapshotPath = $stage.FullName }
    if ($OutputRoot) { $build.OutputRoot = $OutputRoot } else { $build.InPlace = $true }
    & (Join-Path $SourceRoot 'Build-SerpUILive.ps1') @build
} finally {
    $temp = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\', '/')
    if ($stage.Parent.FullName.TrimEnd('\', '/') -ne $temp -or $stage.Name -notmatch '^SerpUI-Data-[a-f0-9]{32}$' -or $stage.LinkType) {
        throw 'Unexpected SerpUI export directory.'
    }
    Remove-Item -LiteralPath $stage.FullName -Recurse -Force
}
