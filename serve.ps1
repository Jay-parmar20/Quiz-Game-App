param(
    [int]$Port = 8000
)

function Start-PythonServerIfAvailable {
    if (Get-Command python -ErrorAction SilentlyContinue) {
        Write-Host "HttpListener not available. Falling back to: python -m http.server $Port"
        python -m http.server $Port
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

$prefix = "http://localhost:$Port/"
$h.Prefixes.Clear()
$h.Prefixes.Add($prefix)
$h.Start()
Write-Host "Serving $prefix"

while ($h.IsListening) {
    try {
        $ctx = $h.GetContext()
        $localPath = $ctx.Request.Url.LocalPath.TrimStart('/')
        if ([string]::IsNullOrWhiteSpace($localPath)) { $localPath = 'index.html' }
         $p = Join-Path (Get-Location) $localPath
        if (Test-Path $p -PathType Container) { $p = Join-Path $p 'index.html' }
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
            '.html' { 'text/html' }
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
        $ctx.Response.OutputStream.Write($b,0,$b.Length)
        $ctx.Response.Close()
    } catch {
        try { $ctx.Response.StatusCode = 500; $ctx.Response.Close() } catch {}
    }
}