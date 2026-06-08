# Endpoint Compliance Automation

PowerShell project for endpoint compliance checks across Windows/macOS inventory exports: encryption, patch age, MFA enrollment, Defender status, and Intune compliance.

## Resume Fit

- IT support and endpoint management.
- Microsoft 365/Intune operational reporting.
- Tier II/Tier III troubleshooting automation.

## Run

```powershell
powershell -ExecutionPolicy Bypass -File scripts\Get-EndpointCompliance.ps1
```

## Production Next Steps

- Add Microsoft Graph adapter.
- Add CSV/HTML report export.
- Add remediation runbook links.
