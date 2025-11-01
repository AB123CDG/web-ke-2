<#
  serve-and-ngrok.ps1
  PowerShell helper to run a simple static server (Python) and ngrok for HTTPS tunneling.

  Usage:
    1. Place this file in your project root (already added).
    2. Open PowerShell in project folder and run: .\serve-and-ngrok.ps1
    3. The script will try to start a local server on port 8000 and then run ngrok.

  Requirements:
    - Python 3 on PATH (for `python -m http.server`).
    - ngrok on PATH (download from https://ngrok.com).
#>

$Port = 8000
$ProjectPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

Write-Host "Serving folder: $ProjectPath`nPort: $Port"

# Check Python
$python = Get-Command python -ErrorAction SilentlyContinue
if(-not $python){ Write-Warning "Python not found in PATH. Install Python 3 or adjust the script."; exit 1 }

# Start python http.server in background
Write-Host "Starting Python HTTP server..."
$startInfo = New-Object System.Diagnostics.ProcessStartInfo
$startInfo.FileName = 'python'
$startInfo.Arguments = "-m http.server $Port"
$startInfo.WorkingDirectory = $ProjectPath
$startInfo.RedirectStandardOutput = $true
$startInfo.RedirectStandardError = $true
$startInfo.UseShellExecute = $false
$proc = [System.Diagnostics.Process]::Start($startInfo)
Start-Sleep -Seconds 1
if($proc -and !$proc.HasExited){ Write-Host "Python server started (PID $($proc.Id))." } else { Write-Warning "Python server failed to start."; exit 1 }

# Check ngrok
$ngrok = Get-Command ngrok -ErrorAction SilentlyContinue
if(-not $ngrok){ Write-Warning "ngrok not found in PATH. Download from https://ngrok.com and place ngrok.exe in PATH."; Write-Host "Press Enter to stop the python server and exit."; Read-Host; $proc.Kill(); exit 1 }

Write-Host "Starting ngrok tunnel on port $Port..."
$ngrokProc = Start-Process -FilePath ngrok -ArgumentList "http $Port" -NoNewWindow -PassThru

Write-Host "ngrok started (PID $($ngrokProc.Id)). Polling ngrok local API to get public URL..."

# Poll ngrok API for tunnels
$api = 'http://127.0.0.1:4040/api/tunnels'
$publicUrl = $null
for($i=0; $i -lt 40; $i++){
  Start-Sleep -Milliseconds 500
  try{
    $resp = Invoke-RestMethod -Uri $api -ErrorAction Stop
    if($resp.tunnels -and $resp.tunnels.Count -gt 0){
      # prefer https tunnel
      $httpsTunnel = $resp.tunnels | Where-Object { $_.public_url -like 'https:*' } | Select-Object -First 1
      $tunnel = $httpsTunnel ?? $resp.tunnels[0]
      $publicUrl = $tunnel.public_url
      break
    }
  } catch {
    # ignore and retry
  }
}

if($publicUrl){
  Write-Host "Public URL found: $publicUrl"
  # open absen_link.html by default
  $target = "$publicUrl/absen_link.html"
  Write-Host "Opening browser to: $target"
  Start-Process $target
} else {
  Write-Warning "Tidak dapat menemukan public URL dari ngrok (cek ngrok console)."
  Write-Host "Please open ngrok UI at http://127.0.0.1:4040 to see tunnels."
}

Write-Host "Press ENTER to stop server and ngrok when finished."
Read-Host

Write-Host "Stopping ngrok and python server..."
try{ $ngrokProc.Kill() } catch {}
try{ $proc.Kill() } catch {}
Write-Host "Stopped."
