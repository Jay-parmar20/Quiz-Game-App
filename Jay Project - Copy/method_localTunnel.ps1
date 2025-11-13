# Method: Use LocalTunnel (No WiFi needed! Works from anywhere)
# This creates a public URL that anyone can access

Write-Host "=========================================="
Write-Host "Starting LocalTunnel Server"
Write-Host "=========================================="
Write-Host ""
Write-Host "This will create a public URL that works from ANY network!"
Write-Host ""

# First, make sure local server is running in another terminal
Write-Host "Step 1: Make sure your server is running on port 8000"
Write-Host "        (Use START.bat or .\serve.ps1 in another window)"
Write-Host ""
Write-Host "Press Enter when server is running..."
Read-Host

Write-Host ""
Write-Host "Step 2: Creating public tunnel..."
Write-Host ""

npx --yes localtunnel --port 8000

# After this runs, you'll get a URL like: https://abc123.loca.lt
# Share that URL on your phone!

