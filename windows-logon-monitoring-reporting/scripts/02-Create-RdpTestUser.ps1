<#
.SYNOPSIS
    Creates a local test user, adds it to Remote Desktop Users, and optionally enables RDP.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string]$Username = "hsn",

    [Parameter(Mandatory = $false)]
    [SecureString]$Password,

    [Parameter(Mandatory = $false)]
    [switch]$EnableRdp
)

if (-not $Password) {
    $Password = Read-Host -Prompt "Enter password for local user '$Username'" -AsSecureString
}

if (-not (Get-LocalUser -Name $Username -ErrorAction SilentlyContinue)) {
    New-LocalUser -Name $Username -Password $Password -FullName "RDP Audit Test User" -Description "Test account for logon monitoring" | Out-Null
}

Add-LocalGroupMember -Group "Remote Desktop Users" -Member $Username -ErrorAction SilentlyContinue

if ($EnableRdp) {
    Set-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control\Terminal Server" -Name "fDenyTSConnections" -Value 0
    Enable-NetFirewallRule -DisplayGroup "Remote Desktop" -ErrorAction SilentlyContinue
}

Write-Output "Configured user '$Username' for RDP testing."
