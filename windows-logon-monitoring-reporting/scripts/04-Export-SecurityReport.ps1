<#
.SYNOPSIS
    Exports failed logon events (Event ID 4625) to an HTML report (e.g., for IIS).
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [int]$Hours = 168,

    [Parameter(Mandatory = $false)]
    [string]$OutputPath = "C:\inetpub\wwwroot\security_report.html"
)

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$rows = & (Join-Path $scriptDir "03-Get-FailedLogons.ps1") -Hours $Hours

$parentDir = Split-Path -Parent $OutputPath
if ($parentDir -and -not (Test-Path $parentDir)) {
    New-Item -Path $parentDir -ItemType Directory -Force | Out-Null
}

$htmlHead = @"
<style>
  body { font-family: Segoe UI, Arial, sans-serif; margin: 24px; color: #1f2937; }
  h1 { font-size: 20px; margin-bottom: 12px; }
  table { border-collapse: collapse; width: 100%; max-width: 900px; }
  th, td { border: 1px solid #d1d5db; padding: 8px 12px; text-align: left; }
  th { background: #111827; color: #ffffff; }
  tr:nth-child(even) { background: #f9fafb; }
</style>
"@

$rows |
    Sort-Object TimeCreated -Descending |
    ConvertTo-Html -Title "Failed Logon Report" -Head $htmlHead -PreContent "<h1>Failed Logon Report (Event ID 4625)</h1>" |
    Out-File -FilePath $OutputPath -Encoding UTF8

Write-Output "Report written to $OutputPath"
