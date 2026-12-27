<#
.SYNOPSIS
    Configures Advanced Audit Policy, Process Creation auditing, and PowerShell Module Logging.
.NOTES
    Run in an elevated (Administrator) PowerShell session.
#>

[CmdletBinding()]
param()

# 1. Enable Logon/Logoff auditing (Success & Failure)
auditpol /set /subcategory:"Logon" /success:enable /failure:enable

# 2. Enable Process Creation auditing (Detailed Tracking)
auditpol /set /subcategory:"Process Creation" /success:enable /failure:enable

# 3. Enable PowerShell Module Logging via Registry (mirrors GPO Administrative Templates)
$psPolicyPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell\ModuleLogging"
$moduleNamesPath = Join-Path $psPolicyPath "ModuleNames"

if (-not (Test-Path $moduleNamesPath)) {
    New-Item -Path $moduleNamesPath -Force | Out-Null
}

Set-ItemProperty -Path $psPolicyPath -Name "EnableModuleLogging" -Value 1 -Type DWord
Set-ItemProperty -Path $moduleNamesPath -Name "*" -Value "*" -Type String

# 4. Refresh Group Policy
gpupdate /force
