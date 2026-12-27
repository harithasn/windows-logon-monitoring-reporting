# Implementation Guide

1. **Advanced Audit Policy (`gpedit.msc` / `auditpol`)**: Open Local Group Policy Editor (`Computer Configuration -> Windows Settings -> Security Settings -> Advanced Audit Policy Configuration -> System Audit Policies`), enable **Audit Logon** (Success and Failure), and run `gpupdate /force`.
2. **Local Account & RDP**: Create test user `hsn`, add to **Remote Desktop Users**, and enable Remote Desktop in Windows Settings.
3. **Simulate & Verify**: Trigger failed sign-ins and verify Event ID `4625` in PowerShell.
4. **Process & PowerShell Logging**: Enable **Audit Process Creation** under Detailed Tracking and **Turn on Module Logging** under `Administrative Templates -> Windows Components -> Windows PowerShell`.
5. **HTML Reporting**: Publish `security_report.html` to `C:\inetpub\wwwroot\` for viewing via browser/IIS.
