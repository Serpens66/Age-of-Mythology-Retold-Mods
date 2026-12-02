#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $InstallRoot,
    [Parameter(Mandatory)] [string] $OutputRoot
)

$ErrorActionPreference = 'Stop'
$install = Get-Item -LiteralPath $InstallRoot
$library = 'game/random_maps/lib2'
$stock = Join-Path $install.FullName "$library/rm_core.xs"
$manifest = Join-Path $install.Parent.Parent.FullName 'appmanifest_1934680.acf'
if ((Get-Content -LiteralPath $manifest -Raw) -notmatch '(?m)^\s*"buildid"\s+"23996698"\s*$' -or
    (Get-FileHash -LiteralPath $stock).Hash -cne '65ABC886982AAFE680BD5E008C1B9A36BAC47043F8329D5A6A77E3D65F0EC784') {
    throw 'Rebase the shared XSBridge hook for this Retold build before producing release files.'
}

$core = [IO.File]::ReadAllText($stock)
$newline = if ($core.Contains([char]13)) { [string][char]13 + [char]10 } else { [string][char]10 }
$main = "mutable void main()$newline"
$generate = "   generate();$newline"
foreach ($anchor in $main, $generate) {
    if ([regex]::Matches($core, [regex]::Escape($anchor)).Count -ne 1) {
        throw 'Expected a single stock map entry point.'
    }
}
$core = $core.Replace($generate, "$generate   xsBridgeAutoRegisterV1();$newline")
$core = $core.Replace($main, ('include "lib2/xsbridge_auto.xs";' + $newline + $newline + $main))
$output = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputRoot)
$destination = Join-Path $output $library
$coreTarget = Join-Path $destination 'rm_core.xs'
$loaderTarget = Join-Path $destination 'xsbridge_auto.xs'
if (Test-Path -LiteralPath $output) {
    throw 'Select a new folder for the XSBridge mod.'
}

$loader = Join-Path $PSScriptRoot "$library/xsbridge_auto.xs"
$loaderText = [IO.File]::ReadAllText($loader).ReplaceLineEndings("`n")
$null = [IO.Directory]::CreateDirectory($destination)
[IO.File]::WriteAllText($loaderTarget, $loaderText)
[IO.File]::WriteAllText($coreTarget, $core)
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'info.txt') -Destination $output
Write-Output "Built XSBridge at $output"
