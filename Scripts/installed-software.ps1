# Installed Software Inventory Script
# Generates a list of installed applications and exports to a CSV file

Write-Host "=== INSTALLED SOFTWARE INVENTORY ===`n"

# Output file location
$outputPath = "$env:USERPROFILE\Desktop\installed-software.csv"
Write-Host "Exporting software list to: $outputPath`n"

# Collect installed software from registry (32-bit and 64-bit)
$software = Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* ,
                            HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\* ,
                            HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* `
            -ErrorAction SilentlyContinue |
            Select-Object DisplayName, DisplayVersion, Publisher, InstallDate |
            Sort-Object DisplayName

# Export to CSV
$software | Export-Csv -Path $outputPath -NoTypeInfomation

Write-Host "Software inventory complete."
Write-Host "File saved to: $outputPath`n"

Write-Host "=== END OF REPORT ===`n"