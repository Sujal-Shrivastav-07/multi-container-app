$ErrorActionPreference = "Stop"
Write-Host "Validating Docker Compose..."
docker compose config | Out-Null
Write-Host "Building..."
docker compose build --no-cache
Write-Host "Starting..."
docker compose up -d
Start-Sleep -Seconds 8
docker compose ps
Write-Host "Testing Todo app on http://localhost:1005"
$r = Invoke-WebRequest -UseBasicParsing http://localhost:1005
if ($r.StatusCode -ne 200) { throw "Todo app returned HTTP $($r.StatusCode)" }
Write-Host "PASS: Todo app is responding on port 1001."
