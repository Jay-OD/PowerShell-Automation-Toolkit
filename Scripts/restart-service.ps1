# Restart Service Script
# Safely restarts a Windows service and reports the result

param(
    [Parameter(Mandatory = $true)]
    [string]$ServiceName
)

Write-Host "=== SERVICE RESTART TOOL ===`n"
Write-Host "Target Service: $ServiceName`n"

# Check if the service exists
$service = Get-Service -Name $ServiceName -ErrorAction SilentlyContinue

if (-not $service) {
    Write-Host "ERROR: Service '$ServiceName' was not found on this system.`n"
    Write-Host "=== END OF REPORT ===`n"
    exit
}

Write-Host "Current Status: $($service.Status)"

# Attempt restart
try {
    Write-Host "Attempting to restart service..."
    Restart-Service -Name $ServiceName -Force -ErrorAction Stop
    Start-Sleep -Seconds 2

    # Refresh service object
    $service = Get-Service -Name $ServiceName
    Write-Host "New Status: $($service.Status)`n"
    Write-Host "Service restart completed successfully.`n"
}
catch {
    Write-Host "ERROR: Failed to restart service."
    Write-Host "Details: $($_.Exception.Message)`n"
}

Write-Host "=== END OF REPORT ===`n"