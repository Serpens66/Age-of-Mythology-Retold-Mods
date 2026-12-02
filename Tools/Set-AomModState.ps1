#requires -Version 7.3
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [string] $StatusPath,

    [string[]] $Enable = @(),
    [string[]] $Disable = @(),
    [switch] $Only,
    [string] $BackupPath
)

$ErrorActionPreference = 'Stop'
$status = Get-Item -LiteralPath $StatusPath
if ($status.Name -ne 'myth-mod-status.json' -or $status.PSIsContainer) {
    throw 'Select the existing myth-mod-status.json from the intended Retold profile.'
}

$original = [IO.File]::ReadAllBytes($status.FullName)
$json = [Text.Encoding]::UTF8.GetString($original).TrimStart([char]0xFEFF) |
    ConvertFrom-Json -AsHashtable -Depth 100
if ($json.Mods -isnot [array] -or $json.Actions -isnot [array]) {
    throw 'Unexpected mod status schema.'
}
foreach ($mod in $json.Mods) {
    if ($mod.Path -isnot [string] -or $mod.Enabled -isnot [bool]) {
        throw 'Unexpected mod entry schema.'
    }
}

if (!$Only -and !$Enable.Count -and !$Disable.Count) {
    $json.Mods | Sort-Object { $_.Priority } | ForEach-Object {
        [pscustomobject]@{
            Path = $_.Path
            Enabled = $_.Enabled
            Priority = $_.Priority
            Title = $_.Title
        }
    }
    return
}

if ($Only -and $Disable.Count) {
    throw 'Use -Only with -Enable to specify the entire active set.'
}
if (!$BackupPath) {
    throw 'Pass -BackupPath with a new file path before changing the profile.'
}
$backup = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($BackupPath)
if (Test-Path -LiteralPath $backup) {
    throw "Backup already exists: $backup"
}

$enabledPaths = @($Enable | ForEach-Object { $_.Replace('/', '\').TrimEnd('\') })
$disabledPaths = @($Disable | ForEach-Object { $_.Replace('/', '\').TrimEnd('\') })
foreach ($path in ($enabledPaths + $disabledPaths)) {
    $matches = @($json.Mods | Where-Object { $_.Path.TrimEnd('\') -eq $path })
    if ($matches.Count -ne 1) {
        throw "Expected one registered mod for '$path', found $($matches.Count)."
    }
    if ($path -in $enabledPaths -and $path -in $disabledPaths) {
        throw "Mod requested as both enabled and disabled: $path"
    }
}

$changes = @(foreach ($mod in $json.Mods) {
    $path = $mod.Path.TrimEnd('\')
    $enabled = $mod.Enabled
    if ($path -in $enabledPaths) {
        $enabled = $true
    } elseif ($Only -or $path -in $disabledPaths) {
        $enabled = $false
    }
    if ($enabled -ne $mod.Enabled) {
        $mod.Enabled = $enabled
        [pscustomobject]@{ Path = $mod.Path; Enabled = $enabled; Priority = $mod.Priority }
    }
})
if (!$changes.Count) { return }

if ($PSCmdlet.ShouldProcess($status.FullName, "Change $($changes.Count) Enabled flags")) {
    if (Get-Process -Name AoMRT_s,AoMRT -ErrorAction SilentlyContinue) {
        throw 'Close Retold before editing its mod status.'
    }
    $stage = Join-Path $status.DirectoryName ('.aom-mod-status-' + [guid]::NewGuid().ToString('N') + '.tmp')
    try {
        $encoded = $json | ConvertTo-Json -Depth 100 -Compress
        [IO.File]::WriteAllText($stage, $encoded, [Text.UTF8Encoding]::new($false))
        $stream = [IO.File]::Open($backup, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
        try {
            $stream.Write($original, 0, $original.Length)
        } finally {
            $stream.Dispose()
        }
        $current = [IO.File]::ReadAllBytes($status.FullName)
        if ([Convert]::ToBase64String($current) -ne [Convert]::ToBase64String($original)) {
            throw 'The profile changed while preparing the edit.'
        }
        [IO.File]::Replace($stage, $status.FullName, [NullString]::Value)
        $changes
    } finally {
        if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage }
    }
}
