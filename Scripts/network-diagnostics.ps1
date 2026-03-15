# Network Diagnostic Script
# Performs basic network tests for troubleshooting connectivity issues

param(
    [string]$Target = "8.8.8.8"
)

Write-Host "=== NETWORK DIAGNOSTICS TOOL ===`n"
Write-Host "Target Host: $Target`n"

# IP Configuration
Write-Host "IP Configuration:"
Get-NetIPAddress | Select-Object InterfaceAlias, IPAddress, AddressFamily
Write-Host ""

# Default Gateway
Write-Host "Default Gateway:"
$gateway = Get-NetRoute -DestinationPrefix "0.0.0.0/0" | Select-Object -First 1 -ExpandProperty NextHop
$gateway
Write-Host ""

# Ping Gateway
if ($gateway) {
    Write-Host "Pinging Gateway ($gateway):"
    Test-Connection -ComputerName $gateway -Count 2 -Quiet
    Write-Host ""
} else {
    Write-Host "No gateway detected.`n"
}

# DNS Resolution Test
Write-Host "DNS Resolution Test (resolving www.microsoft.com):"
try {
    Resolve-DnsName "www.microsoft.com" -ErrorAction Stop | Select-Object Name, IPAddress
} catch {
    Write-Host "DNS Resolution failed: $($_.Exception.Mesage)"
}
Write-Host ""

# Ping Target
Write-Host "Pinging Target ($Target):"
Test-Connection -ComputerName $Target -Count 2
Write-Host ""

# Internet Connectivity Test
Write-Host "Testing Internet Connectivity:"
try {
    Invoke-WebRequest -Uri "https://www.microsoft.com" -UseBasicParsing -TimeoutSec 5 | Out-Null
    Write-Host "Internet: Unreachable`n"
}

# Test-NetConnection
Write-Host "Test-NetConnection Summary:"
Test-NetConnection -ComputerName $Target
Write-Host ""

Write-Host "=== END OF REPORT ===`n"