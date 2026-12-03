[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$SnapshotPath,

    [Parameter(Mandatory)]
    [string]$OutputPath
)

$ErrorActionPreference = 'Stop'
$relative = 'game/data/gameplay/god_powers/greek.godpowers.XMB'
$snapshotFile = Join-Path (Resolve-Path -LiteralPath $SnapshotPath).Path $relative
$hash = (Get-FileHash -LiteralPath $snapshotFile).Hash
if ($hash -ne '66744BA332CB7E2989465FBE055D009C20EE00A5041D620FF37E6C8915E56672') {
    throw 'Expected the uncompressed Greek power XMB shared by Retold 19.17020 and 19.18883.'
}

$bytes = [IO.File]::ReadAllBytes($snapshotFile)
$encoding = [Text.Encoding]::Unicode
# Same-width edits to the Restoration record in the verified input XMB.
foreach ($change in @(
    @{ Field = 'rangeindicator range'; Offset = 9868; Before = '25.0'; After = '37.0' }
    @{ Field = 'activetime'; Offset = 10286; Before = '6'; After = '9' }
    @{ Field = 'radius'; Offset = 10314; Before = '25.0'; After = '37.0' }
)) {
    $value = $encoding.GetBytes($change.After)
    if ($change.Before.Length -ne $change.After.Length -or
        $encoding.GetString($bytes, $change.Offset, $value.Length) -cne $change.Before) {
        throw "Unexpected source value for $($change.Field)."
    }
    [Array]::Copy($value, 0, $bytes, $change.Offset, $value.Length)
}

$destination = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputPath)
$null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($destination))
[IO.File]::WriteAllBytes($destination, $bytes)
