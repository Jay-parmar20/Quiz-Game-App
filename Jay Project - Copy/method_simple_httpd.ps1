# Method: Simple HTTP Server using Windows Built-in Tools
# This uses PowerShell's built-in capabilities

param(
    [int]$Port = 8000
)

$projectPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectPath

# Get IP address
$ipAddress = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object {
    $_.InterfaceAlias -notlike "*Loopback*" -and 
    $_.IPAddress -notlike "169.254.*"
}).IPAddress | Select-Object -First 1

if (-not $ipAddress) {
    $ipAddress = "192.168.1.13"
}

Write-Host "=========================================="
Write-Host "Simple HTTP Server (Port $Port)"
Write-Host "=========================================="
Write-Host ""
Write-Host "Server URL: http://$ipAddress`:$Port/"
Write-Host "Phone URL: http://$ipAddress`:$Port/quiz_standalone.html"
Write-Host ""
Write-Host "Starting server..."
Write-Host "Press Ctrl+C to stop"
Write-Host "=========================================="
Write-Host ""

# Start Python server (if available) or fallback to Node
if (Get-Command python -ErrorAction SilentlyContinue) {
    python -m http.server $Port --bind 0.0.0.0
} elseif (Get-Command node -ErrorAction SilentlyContinue) {
    npx --yes http-server -p $Port -a 0.0.0.0 --cors
} else {
    Write-Host "Error: Python or Node.js not found!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Python: https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host "Or use: .\serve.ps1 (may need admin)" -ForegroundColor Yellow
}

