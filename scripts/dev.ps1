# Jekyll Local Dev Script (Docker)
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\dev.ps1

Write-Host "Starting Jekyll local dev server..." -ForegroundColor Green
Write-Host "Open http://localhost:4000 in your browser" -ForegroundColor Cyan

docker compose up
