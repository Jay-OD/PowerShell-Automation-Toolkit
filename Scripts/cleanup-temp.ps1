# Temporary File Cleanup Script
# Removes common temporary files to improve performance and free diskspace

Write-Host "=== TEMPORARY FILE CLEANUP STARTED ===`n"

# Windows temp directory
$windowsTemp = "C:\Windows\Temp"
Write-Host "Cleaning Windows Temp: $windowsTemp"
Get-ChildItem -Path $windowsTemp -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue

# User temp directory
$userTemp = $env:TEMP
Write-Host "Cleaning User Temp: $userTemp"
Get-ChildItem -Path $userTemp -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue

# SoftwareDistribution (Windows Update Leftovers)
$updateCache = "C\Windows\SoftwareDistribution\Download"
Write-Host "Cleaning Windows Update Chache: $updateCache"
Get-ChildItem -Path $updateCache -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue

# Recycle Bin
Write-Host "Emptying Recycle Bin"
Clear-RecycleBin -Force -ErrorAction SilentlyContinue
Write-Host "`n=== CLEANUP COMPLETE ==="
