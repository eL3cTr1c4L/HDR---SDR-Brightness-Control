$ErrorActionPreference = "Stop"

Write-Host "Compiling SetSDR.exe..."
cl SetSDR.cpp /EHsc /Fe:SetSDR.exe User32.lib

Write-Host "Creating package folder..."
New-Item -ItemType Directory -Force -Path "SDRPackage" | Out-Null

Copy-Item SetSDR.exe SDRPackage
Copy-Item SDRBrightness.ahk SDRPackage
Copy-Item config.ini SDRPackage
Copy-Item README.txt SDRPackage

Write-Host "Creating ZIP..."
Compress-Archive -Path SDRPackage -DestinationPath SDRBrightness.zip -Force

Write-Host "Done!"
