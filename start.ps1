$ErrorActionPreference = "Stop"

$RootDir = $PSScriptRoot
$DataDir = Join-Path $RootDir ".n8n-data"
$EnvFile = Join-Path $RootDir ".env"
$EnvExample = Join-Path $RootDir ".env.example"

if (-not (Test-Path $DataDir)) {
    New-Item -ItemType Directory -Path $DataDir | Out-Null
}

if (-not (Test-Path $EnvFile) -and (Test-Path $EnvExample)) {
    Copy-Item $EnvExample $EnvFile
}

if (Test-Path $EnvFile) {
    Get-Content $EnvFile | ForEach-Object {
        $line = $_.Trim()
        if ($line -and -not $line.StartsWith("#") -and $line.Contains("=")) {
            $parts = $line.Split("=", 2)
            $key = $parts[0].Trim()
            $value = $parts[1].Trim()
            [Environment]::SetEnvironmentVariable($key, $value, "Process")
        }
    }
}

# Store n8n database, encryption key, and workflow data inside this repo's .n8n-data folder
$env:N8N_USER_FOLDER = $DataDir

$N8nBin = Join-Path $RootDir "node_modules\.bin\n8n.cmd"
if (-not (Test-Path $N8nBin)) {
    Write-Error "n8n is not installed. Run 'npm install' first."
    exit 1
}

Write-Host "Starting n8n with data directory: $DataDir"
Write-Host "Open http://$($env:N8N_HOST):$($env:N8N_PORT) in your browser once ready."
& $N8nBin start
