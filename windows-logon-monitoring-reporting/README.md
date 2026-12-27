# Enhancing Windows Security with Logon Monitoring and Reporting

Course-end cybersecurity project by **Haritha S Nair** (`harithasarachandran@gmail.com`), focused on configuring Windows Server 2022 audit policies, monitoring failed logon attempts (Event ID `4625`), enabling PowerShell logging, and publishing HTML reports to IIS (`C:\inetpub\wwwroot\security_report.html`).

## Repository Structure

```text
windows-logon-monitoring-reporting/
├── README.md
├── LICENSE
├── .gitignore
├── scripts/
│   ├── 01-Configure-AuditPolicy.ps1
│   ├── 02-Create-RdpTestUser.ps1
│   ├── 03-Get-FailedLogons.ps1
│   └── 04-Export-SecurityReport.ps1
├── docs/
│   └── implementation-guide.md
└── samples/
    └── security_report.sample.html
```

## Quick Start (Run as Administrator)

1. **Configure Advanced Audit Policy & PowerShell Logging**
   ```powershell
   .\scripts\01-Configure-AuditPolicy.ps1
   ```
2. **Create Test User & Enable RDP Access**
   ```powershell
   .\scripts\02-Create-RdpTestUser.ps1 -Username "hsn"
   ```
3. **Query Failed Logons (Event ID 4625)**
   ```powershell
   .\scripts\03-Get-FailedLogons.ps1 -Hours 24
   ```
4. **Generate HTML Report for IIS**
   ```powershell
   .\scripts\04-Export-SecurityReport.ps1 -OutputPath "C:\inetpub\wwwroot\security_report.html"
   ```

## Notes & Limitations

- Event property indices (`Properties[5]` and `Properties[19]`) in the original course-end command can vary slightly across Windows builds/locales; `03-Get-FailedLogons.ps1` and `04-Export-SecurityReport.ps1` include safe fallbacks and XML parsing support.
- Avoid hardcoding passwords in scripts; use `-AsSecureObject` or `Read-Host -AsSecureString` when creating accounts.
