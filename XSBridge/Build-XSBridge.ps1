#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $InstallRoot,
    [Parameter(Mandatory)] [string] $OutputRoot
)

$ErrorActionPreference = 'Stop'
$output = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputRoot)
if (Test-Path -LiteralPath $output) {
    throw 'Select a new folder for the XSBridge mod.'
}

& (Join-Path $PSScriptRoot 'New-XSBridgeCore.ps1') -InstallRoot $InstallRoot -OutputRoot $output
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'info.txt') -Destination $output
Write-Output "Built XSBridge at $output"
