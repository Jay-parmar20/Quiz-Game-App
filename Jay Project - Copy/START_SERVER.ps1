# Quick Server Starter Script
# This script helps you start the server with network access

param(
    [int]$Port = 8000
)

$projectPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectPath

Write-Host "=========================================="
Write-Host "Quiz App Server Starter"
Write-Host "=========================================="
Write-Host ""

# Get IP address
$ipAddress = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.InterfaceAlias -notlike "*Loopback*" -and $_.IPAddress -notlike "169.254.*"}).IPAddress | Select-Object -First 1

if (-not $ipAddress) {
    $ipAddress = "192.168.1.13"  # Fallback to known IP
}

Write-Host "Your IP Address: $ipAddress"
Write-Host "Port: $Port"
Write-Host ""

# Check for Python (preferred method for network access)
if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "Starting Python server with network access..." -ForegroundColor Green
    Write-Host ""
    Write-Host "=========================================="
    Write-Host "Server URLs:"
    Write-Host "  Local:  http://localhost:$Port/"
    Write-Host "  Network: http://$ipAddress:$Port/"
    Write-Host "=========================================="
    Write-Host ""
    Write-Host "📱 On your phone, open:"
    Write-Host "   http://$ipAddress:$Port/quiz_standalone.html" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Press Ctrl+C to stop the server"
    Write-Host "=========================================="
    Write-Host ""
    
    # Start Python server with network binding
    python -m http.server $Port --bind 0.0.0.0
    exit
}

# Fallback to PowerShell HttpListener
Write-Host "Python not found. Using PowerShell server..." -ForegroundColor Yellow
Write-Host "Note: You may need to run PowerShell as Administrator for network access" -ForegroundColor Yellow
Write-Host ""

& "$projectPath\serve.ps1" -Port $Port

