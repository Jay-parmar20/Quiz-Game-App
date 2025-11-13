param(
    [int]$Port = 8000
)

# Check if running as admin (needed for network binding)
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host "Note: Running without admin privileges. Binding to all interfaces may require elevation." -ForegroundColor Yellow
    Write-Host "If network access doesn't work, run PowerShell as Administrator and try again." -ForegroundColor Yellow
    Write-Host ""
}

function Start-PythonServerIfAvailable {
    if (Get-Command python -ErrorAction SilentlyContinue) {
        Write-Host "HttpListener not available. Using Python server with network access..."
        Write-Host "=========================================="
        Write-Host "Server is running!"
        Write-Host "Local:  http://localhost:$Port/"
        Write-Host "Network: http://192.168.1.13:$Port/"
        Write-Host "=========================================="
        Write-Host ""
        Write-Host "On your phone, use: http://192.168.1.13:$Port/quiz_standalone.html"
        Write-Host ""
        Write-Host "Press Ctrl+C to stop the server"
        Write-Host "=========================================="
        python -m http.server $Port --bind 0.0.0.0
        return $true
    }
    return $false
}

try {
    $type = [Type]::GetType('System.Net.HttpListener, System.Net.HttpListener', $false)
    if (-not $type) { $type = [System.Net.HttpListener] }
    $h = [System.Net.HttpListener]::new()
} catch {
    if (Start-PythonServerIfAvailable) { return }
    Write-Error "System.Net.HttpListener is not available, and Python was not found. Install Python or Node (then use: npx http-server $Port)."
    exit 1
}

$prefixLocal = "http://localhost:$Port/"
# Try to bind to all interfaces, fallback to localhost if it fails
$prefixNetwork = "http://+:$Port/"  # Listen on all network interfaces

$h.Prefixes.Clear()
try {
    $h.Prefixes.Add($prefixNetwork)
    $networkAccess = $true
} catch {
    Write-Host "Warning: Could not bind to all interfaces. Trying localhost only..." -ForegroundColor Yellow
    $h.Prefixes.Add($prefixLocal)
    $networkAccess = $false
}
$h.Start()
Write-Host "=========================================="
Write-Host "Server is running!"
Write-Host "Local:  $prefixLocal"
if ($networkAccess) {
    Write-Host "Network: http://192.168.1.13:$Port/"
    Write-Host ""
    Write-Host "On your phone, use: http://192.168.1.13:$Port/quiz_standalone.html"
} else {
    Write-Host ""
    Write-Host "Network access not available." -ForegroundColor Yellow
    Write-Host "To enable network access, run PowerShell as Administrator." -ForegroundColor Yellow
    Write-Host "Or use Python: python -m http.server $Port --bind 0.0.0.0" -ForegroundColor Yellow
}
Write-Host ""
Write-Host "Press Ctrl+C to stop the server"
Write-Host "=========================================="

while ($h.IsListening) {
    try {
        $ctx = $h.GetContext()
        
        # Accept any hostname to avoid "Invalid Hostname" error
        $hostname = $ctx.Request.Headers["Host"]
        if ($hostname) {
            # Allow any hostname to connect
        }
        
        $localPath = $ctx.Request.Url.LocalPath.TrimStart('/')
        if ([string]::IsNullOrWhiteSpace($localPath)) { $localPath = 'quiz_standalone.html' }
         $p = Join-Path (Get-Location) $localPath
        if (Test-Path $p -PathType Container) { $p = Join-Path $p 'quiz_standalone.html' }
        if (-not (Test-Path $p)) {
            $ctx.Response.StatusCode = 404
            $b = [Text.Encoding]::UTF8.GetBytes('Not Found')
            $ctx.Response.OutputStream.Write($b,0,$b.Length)
            $ctx.Response.Close()
            continue
        }

        $b = [IO.File]::ReadAllBytes($p)
        $ext = [IO.Path]::GetExtension($p).ToLower()
        $ct = switch ($ext) {
            '.html' { 'text/html; charset=utf-8' }
            '.json' { 'application/json' }
            '.css'  { 'text/css' }
            '.js'   { 'application/javascript' }
            '.png'  { 'image/png' }
            '.jpg'  { 'image/jpeg' }
            '.jpeg' { 'image/jpeg' }
            '.svg'  { 'image/svg+xml' }
            '.webmanifest' { 'application/manifest+json' }
            default  { 'application/octet-stream' }
        }
        $ctx.Response.ContentType = $ct
        $ctx.Response.AddHeader("Access-Control-Allow-Origin", "*")
        $ctx.Response.OutputStream.Write($b,0,$b.Length)
        $ctx.Response.Close()
    } catch {
        try { 
            $ctx.Response.StatusCode = 500
            $ctx.Response.Close() 
        } catch {}
    }
}