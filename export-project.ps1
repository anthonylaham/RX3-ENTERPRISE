# RESET Enterprise - Export Script
$projectName = "RESET_ENTERPRISE_EXPORT"
$exportFolder = "..\$projectName"
$zipFile = "..\$projectName.zip"

Write-Host "Starting export..."

# 1. Prepare clean copy
$exclude = @("node_modules", ".next", ".git", ".agent", ".gemini", "tmp", "out", "dist")

if (Test-Path $exportFolder) { Remove-Item -Path $exportFolder -Recurse -Force }
New-Item -ItemType Directory -Force -Path $exportFolder | Out-Null

Get-ChildItem -Path . -Exclude $exclude | ForEach-Object {
    Copy-Item $_.FullName -Destination $exportFolder -Recurse -Force
}

# 2. Doc
if (Test-Path "HANDOVER.md") {
    Copy-Item "HANDOVER.md" -Destination "$exportFolder\LISEZ_MOI.md"
}

# 3. Zip
Write-Host "Creating ZIP..."
if (Test-Path $zipFile) { Remove-Item $zipFile -Force }
Compress-Archive -Path "$exportFolder\*" -DestinationPath $zipFile -Force

# 4. Cleanup
Remove-Item -Path $exportFolder -Recurse -Force

Write-Host "Export completed successfully!"
Write-Host "File location: $zipFile"
