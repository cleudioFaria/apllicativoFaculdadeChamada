# Publica app Flutter Web + API no Render (mesma URL).
# Uso: .\deploy_nuvem.ps1
# Depois: git add backend/public && git commit && git push

$ErrorActionPreference = "Stop"
$Root = $PSScriptRoot
$Frontend = Join-Path $Root "frontend"
$Public = Join-Path $Root "backend\public"

Write-Host "=== Build Flutter Web (release) ===" -ForegroundColor Cyan
Push-Location $Frontend
flutter pub get
flutter build web --release
Pop-Location

if (-not (Test-Path (Join-Path $Frontend "build\web\index.html"))) {
    Write-Host "ERRO: build/web nao gerado." -ForegroundColor Red
    exit 1
}

Write-Host "=== Copiando para backend/public ===" -ForegroundColor Cyan
if (Test-Path $Public) { Remove-Item $Public -Recurse -Force }
Copy-Item (Join-Path $Frontend "build\web") $Public -Recurse

Write-Host ""
Write-Host "OK! Proximos passos:" -ForegroundColor Green
Write-Host "  1. git add backend/public"
Write-Host "  2. git commit -m ""Atualiza app web com autenticacao"""
Write-Host "  3. git push"
Write-Host "  4. No Render: aguarde redeploy do servico api-chamada-backend"
Write-Host ""
Write-Host "No Render, confira Environment:" -ForegroundColor Yellow
Write-Host "  - JWT_SECRET (obrigatorio)"
Write-Host "  - DATABASE_URL (Neon, para usuarios persistirem)"
Write-Host "  - CORS_ORIGIN (opcional se app e API no mesmo dominio)"
Write-Host ""
Write-Host "URL do app: https://app-chamada-onibus.onrender.com" -ForegroundColor Cyan
