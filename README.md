# Endpoint Compliance Automation

A PowerShell compliance automation project for checking encryption, patch age, Defender health, and MFA registration across endpoint inventory exports.

## Stack

PowerShell, endpoint management, compliance reporting

## Problem

IT support teams need repeatable endpoint compliance checks that can be run before audits, onboarding reviews, or remediation batches.

## Architecture

- The script accepts an optional CSV input path.
- It emits objects with device, status, and issue list.
- Default sample data makes the script runnable without external systems.

## Implemented Production Readiness

- CI executes the PowerShell script in automation.
- Compliance findings use stable reason codes.
- The script supports both sample mode and CSV input mode.

## Run And Test

```powershell
powershell -ExecutionPolicy Bypass -File scripts\Get-EndpointCompliance.ps1
```

## Quality Gates

- Project-specific GitHub Actions workflow included under .github/workflows/ci.yml.
- Generated build outputs and dependency folders are excluded through .gitignore.
- Tests and validation commands are intentionally small enough to run during code review.

## Production Extension Points

- Add Microsoft Graph device inventory adapter.
- Export HTML and CSV reports.
- Add remediation links for each failure reason.

## Repository Hygiene

This repository contains original portfolio code only. It does not include employer source code, private resumes, generated binaries, local credentials, or large media files.

