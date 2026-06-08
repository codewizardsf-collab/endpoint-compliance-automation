param(
    [string]$InputPath = ""
)

$devices = if ($InputPath -and (Test-Path -LiteralPath $InputPath)) {
    Import-Csv -LiteralPath $InputPath
} else {
    @(
        [pscustomobject]@{ Device = "WIN-1001"; Encrypted = "true"; PatchAgeDays = 8; DefenderHealthy = "true"; MfaRegistered = "true" },
        [pscustomobject]@{ Device = "WIN-1002"; Encrypted = "false"; PatchAgeDays = 41; DefenderHealthy = "true"; MfaRegistered = "false" }
    )
}

$devices | ForEach-Object {
    $issues = @()
    if ($_.Encrypted -ne "true") { $issues += "disk_encryption" }
    if ([int]$_.PatchAgeDays -gt 30) { $issues += "patch_age" }
    if ($_.DefenderHealthy -ne "true") { $issues += "defender" }
    if ($_.MfaRegistered -ne "true") { $issues += "mfa" }

    [pscustomobject]@{
        Device = $_.Device
        Status = if ($issues.Count -eq 0) { "compliant" } else { "non_compliant" }
        Issues = $issues -join ","
    }
}
