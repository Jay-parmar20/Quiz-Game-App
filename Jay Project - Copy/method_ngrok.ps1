# Method: Use ngrok (Professional tunneling - requires account)
# Visit https://ngrok.com and sign up for free account

Write-Host "=========================================="
Write-Host "Starting ngrok Tunnel"
Write-Host "=========================================="
Write-Host ""
Write-Host "First time setup:"
Write-Host "1. Download ngrok from: https://ngrok.com/download"
Write-Host "2. Extract ngrok.exe to this folder"
Write-Host "3. Sign up at https://dashboard.ngrok.com"
Write-Host "4. Get your authtoken and run: .\ngrok.exe authtoken YOUR_TOKEN"
Write-Host ""

if (-not (Test-Path ".\ngrok.exe")) {
    Write-Host "ERROR: ngrok.exe not found in this folder!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please download from: https://ngrok.com/download" -ForegroundColor Yellow
    Write-Host "Extract ngrok.exe to: $(Get-Location)" -ForegroundColor Yellow
    pause
    exit
}

Write-Host "Step 1: Make sure your server is running on port 8000"
Write-Host "        (Use START.bat or .\serve.ps1 in another window)"
Write-Host ""
Write-Host "Press Enter when server is running..."
Read-Host

Write-Host ""
Write-Host "Starting ngrok tunnel..."
Write-Host "You'll get a public HTTPS URL you can use from anywhere!"
Write-Host ""

.\ngrok.exe http 8000

