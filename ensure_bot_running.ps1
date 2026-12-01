$ErrorActionPreference = "SilentlyContinue"
$WorkDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $WorkDir

# Check if port 8000 is already listening
$listening = Get-NetTCPConnection -LocalPort 8000 -State Listen -ErrorAction SilentlyContinue
if ($listening) {
    exit 0
}

# Find python executable
$pythonExe = (Get-Command python -ErrorAction SilentlyContinue).Source
if (-not $pythonExe) {
    $pythonExe = "C:\Users\Admin\AppData\Local\Programs\Python\Python314\python.exe"
}

$logOut = Join-Path $WorkDir "backend\bot_server.log"
$logErr = Join-Path $WorkDir "backend\bot_server_err.log"

Start-Process -FilePath $pythonExe `
    -ArgumentList "-m uvicorn backend.main:app --host 0.0.0.0 --port 8000" `
    -WorkingDirectory $WorkDir `
    -WindowStyle Hidden `
    -RedirectStandardOutput $logOut `
    -RedirectStandardError $logErr
