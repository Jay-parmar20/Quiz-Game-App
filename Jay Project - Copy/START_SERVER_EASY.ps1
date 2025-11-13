# Easy Server Starter - Uses Python for reliable network access
# This is the recommended way to start the server for mobile access

param(
    [int]$Port = 8000
)

$projectPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectPath

Write-Host "=========================================="
Write-Host "Quiz App Server - Easy Mode"
Write-Host "=========================================="
Write-Host ""

# Get IP address
$ipAddress = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object {
    $_.InterfaceAlias -notlike "*Loopback*" -and 
    $_.IPAddress -notlike "169.254.*"
}).IPAddress | Select-Object -First 1

if (-not $ipAddress) {
    $ipAddress = "192.168.1.13"
}

Write-Host "Starting server on port $Port..." -ForegroundColor Green
Write-Host ""

# Check for Python (best option)
if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "✓ Using Python server (best for network access)" -ForegroundColor Green
    Write-Host ""
    Write-Host "=========================================="
    Write-Host "Server URLs:"
    Write-Host "  Local:  http://localhost:$Port/" -ForegroundColor Cyan
    Write-Host "  Network: http://$ipAddress:$Port/" -ForegroundColor Cyan
    Write-Host "=========================================="
    Write-Host ""
    Write-Host "📱 On your phone, open:" -ForegroundColor Yellow
    Write-Host "   http://$ipAddress:$Port/quiz_standalone.html" -ForegroundColor White -BackgroundColor DarkBlue
    Write-Host ""
    Write-Host "Make sure your phone and computer are on the same WiFi!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Gray
    Write-Host "=========================================="
    Write-Host ""
    
    # Start Python server with network binding
    python -m http.server $Port --bind 0.0.0.0
    exit
}

# Check for Node.js
if (Get-Command node -ErrorAction SilentlyContinue) {
    Write-Host "✓ Using Node.js http-server" -ForegroundColor Green
    Write-Host ""
    Write-Host "Installing http-server (one-time setup)..." -ForegroundColor Yellow
    npm install -g http-server 2>$null
    
    Write-Host ""
    Write-Host "=========================================="
    Write-Host "Server URLs:"
    Write-Host "  Local:  http://localhost:$Port/" -ForegroundColor Cyan
    Write-Host "  Network: http://$ipAddress:$Port/" -ForegroundColor Cyan
    Write-Host "=========================================="
    Write-Host ""
    Write-Host "📱 On your phone, open:" -ForegroundColor Yellow
    Write-Host "   http://$ipAddress:$Port/quiz_standalone.html" -ForegroundColor White -BackgroundColor DarkBlue
    Write-Host ""
    Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Gray
    Write-Host "=========================================="
    Write-Host ""
    
    npx http-server -p $Port -a 0.0.0.0
    exit
}

# Fallback to PowerShell server
Write-Host "⚠ Python and Node.js not found. Using PowerShell server..." -ForegroundColor Yellow
Write-Host "Note: You may need to run as Administrator for network access" -ForegroundColor Yellow
Write-Host ""
Write-Host "For better results, install Python: https://www.python.org/downloads/" -ForegroundColor Cyan
Write-Host ""

& "$projectPath\serve.ps1" -Port $Port

