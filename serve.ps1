# 本地预览官网：右键「使用 PowerShell 运行」，然后打开 http://127.0.0.1:8090
# 看完按 Ctrl+C 停止。
$ErrorActionPreference = "Stop"
$port = 8090
Write-Host ""
Write-Host "  Tinsou 听述 官网预览" -ForegroundColor Green
Write-Host "  首页：    http://127.0.0.1:$port/"
Write-Host "  隐私政策：http://127.0.0.1:$port/privacy.html"
Write-Host "  版本清单：http://127.0.0.1:$port/version.json"
Write-Host ""
Write-Host "  按 Ctrl+C 停止" -ForegroundColor DarkGray
Write-Host ""
Set-Location $PSScriptRoot
python -m http.server $port --bind 127.0.0.1
