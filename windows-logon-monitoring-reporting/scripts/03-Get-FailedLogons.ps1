<#
.SYNOPSIS
    Queries Windows Security Event Log for failed logon attempts (Event ID 4625).
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [int]$Hours = 168
)

$startTime = (Get-Date).AddHours(-1 * [Math]::Abs($Hours))

$events = Get-WinEvent -FilterHashtable @{
    LogName   = 'Security'
    Id        = 4625
    StartTime = $startTime
} -ErrorAction SilentlyContinue

$events | ForEach-Object {
    $xml = [xml]$_.ToXml()
    $eventData = @{}
    foreach ($data in $xml.Event.EventData.Data) {
        $eventData[$data.Name] = $data.'#text'
    }

    $user = if ($eventData['TargetUserName']) { $eventData['TargetUserName'] } else { $_.Properties[5].Value }
    $ip   = if ($eventData['IpAddress']) { $eventData['IpAddress'] } else { $_.Properties[19].Value }

    [PSCustomObject]@{
        TimeCreated = $_.TimeCreated
        User        = $user
        IP          = $ip
        LogonType   = $eventData['LogonType']
        Status      = $eventData['Status']
    }
}
