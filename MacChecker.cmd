@echo off
:: Request admin privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

powershell -Command "$mac = (Get-NetAdapter -Physical | Where-Object {$_.Status -eq 'Up'}).MacAddress; Write-Host \"Current mac address: $mac\""

pause >nul
