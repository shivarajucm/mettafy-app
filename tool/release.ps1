# Builds the production website + app into build\www and (optionally)
# deploys it to Cloudflare Pages. See docs/DEPLOY.md.
#
#   powershell -ExecutionPolicy Bypass -File tool\release.ps1              # build, all release checks
#   powershell -ExecutionPolicy Bypass -File tool\release.ps1 -Preview     # review copy: drafts allowed, noindex
#   powershell -ExecutionPolicy Bypass -File tool\release.ps1 -Deploy      # build, then upload to Pages
#
# The domain and API come from the "production" block of site\site.config.json.

param([switch]$Preview, [switch]$Deploy, [string]$Project = 'mettafy')

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$cfg = (Get-Content (Join-Path $root 'site\site.config.json') -Raw | ConvertFrom-Json).production
$api = $cfg.api_base

Push-Location $root
try {
  flutter test
  if ($LASTEXITCODE -ne 0) { throw 'flutter test failed' }
  flutter build web --release --pwa-strategy=none --base-href /app/ "--dart-define=API_BASE_URL=$api" "--dart-define=SITE_URL=$($cfg.site_url)" --output build\web-prod
  if ($LASTEXITCODE -ne 0) { throw 'flutter build web failed' }

  $siteArgs = @('tool\build_site.py', '--prod', '--app', 'build\web-prod', '--out', 'build\www')
  if ($Preview) { $siteArgs += '--preview' }
  python @siteArgs
  if ($LASTEXITCODE -ne 0) { throw 'website build stopped (see the list above)' }

  if ($Deploy) {
    # Needs Node and a one-time `npx wrangler login`. A preview goes to a
    # separate branch URL (https://preview.<project>.pages.dev), never the domain.
    $branch = if ($Preview) { 'preview' } else { 'main' }
    npx wrangler pages deploy build\www --project-name $Project --branch $branch --commit-dirty=true
    if ($LASTEXITCODE -ne 0) { throw 'wrangler pages deploy failed' }
  }
} finally { Pop-Location }

Write-Host ''
Write-Host "Built build\www for $($cfg.site_url) (API $api)$(if ($Preview) { ' as a noindex preview' })."
