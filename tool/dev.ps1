# Starts the whole Mettafy working version on this computer.
#
#   powershell -ExecutionPolicy Bypass -File tool\dev.ps1            # start (keeps data)
#   powershell -ExecutionPolicy Bypass -File tool\dev.ps1 -Reset     # start with fresh demo data
#   powershell -ExecutionPolicy Bypass -File tool\dev.ps1 -Supabase  # database = Supabase (backend\.env)
#
# Needs Docker Desktop and Flutter. The first start downloads the AI models (~2.2 GB).

param([switch]$Reset, [switch]$Supabase, [int]$Port = 8765)

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$backend = Join-Path $root 'backend'

# 1. Docker running?
docker info *> $null
if ($LASTEXITCODE -ne 0) {
  Write-Host 'Starting Docker Desktop...'
  Start-Process 'C:\Program Files\Docker\Docker\Docker Desktop.exe'
  do { Start-Sleep 3; docker info *> $null } until ($LASTEXITCODE -eq 0)
}

# 2. Backend settings
if (-not (Test-Path (Join-Path $backend '.env'))) {
  Copy-Item (Join-Path $backend '.env.example') (Join-Path $backend '.env')
  Write-Host 'Created backend\.env from the example. Set JWT_SECRET in it before sharing this anywhere.'
}

# 3. API + AI (+ local database unless Supabase)
Push-Location $backend
try {
  if ($Supabase) { docker compose up -d --build }
  else { docker compose --profile localdb up -d --build }

  Write-Host 'Waiting for the API...'
  $ok = $false
  for ($i = 0; $i -lt 60 -and -not $ok; $i++) {
    try { $h = Invoke-RestMethod http://localhost:8000/health -TimeoutSec 3; $ok = $h.database } catch { Start-Sleep 2 }
  }
  if (-not $ok) { throw 'The API did not come up. Check: docker compose logs api' }

  if ($Reset) {
    Write-Host 'Rebuilding tables and demo data...'
    docker compose exec -T api python -m app.reset
  }
  $h = Invoke-RestMethod http://localhost:8000/health
  Write-Host ("API ready. AI chat model: {0}, embeddings: {1}" -f $h.ai.chat_model, $h.ai.embed_model)
} finally { Pop-Location }

# 4. Web app
Push-Location $root
try {
  flutter build web --pwa-strategy=none --base-href /app/ --dart-define=API_BASE_URL=http://localhost:8000/api --dart-define=SITE_URL=http://localhost:$Port
  if ($LASTEXITCODE -ne 0) { throw 'flutter build web failed' }
  # Public website at / and the app at /app/ (docs/WEBSITE.md).
  python (Join-Path $root 'tool\build_site.py') --app (Join-Path $root 'build\web') --out (Join-Path $root 'build\www')
  if ($LASTEXITCODE -ne 0) { throw 'website build failed' }
} finally { Pop-Location }

$web = Join-Path $root 'build\www'
Write-Host ""
Write-Host "Mettafy is running:"
Write-Host "  Website  http://localhost:$Port"
Write-Host "  App      http://localhost:$Port/app/"
Write-Host "  API docs http://localhost:8000/docs"
Write-Host "  Accounts see docs\DEMO.md"
Write-Host "Press Ctrl+C to stop the web server (the API keeps running; stop it with: docker compose stop, in backend\)."
python (Join-Path $root "tool\serve_web.py") $Port $web

