# System Health Check Script
# Collects basic system information for troubleshooting and diagnostics

Write-Host "=== SYSTEM HEALTH REPORT ===`n"

# Operating System Information
Write-Host "Operating System Information:"
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, OSArchitecture
Write-Host ""

# System Uptime
Write-Host "System Uptime:"
(Get-CimInstance Win32_OperatingSystem).LastBootTime
Write-Host ""

# CPU Load
Write-Host "CPU Load Percentage:"
Get-CimInstance Win32_Processor | Select-Object LoadPercentage
Write-Host ""

# Memory Usage
Write-Host "Memory Usage (Total / Free):"
Get-CimInstance Win32_OperatingSystem | Select-Object TotalVisableMemorySize, FreePhysicalMemory
Write-Host ""

# Disk Usage
Write-Host "Disk Usage:"
Get-PSDrive -PSProvider FileSystem | Select-Object Name, Used, Free
Write-Host ""

# Logged-in User
Write-Host "Current User:"
$env:USERNAME
Write-Host ""

Write-Host "=== END OF REPORT ===`n"