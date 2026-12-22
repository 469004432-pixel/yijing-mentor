# 易道子 · 易经智慧导师 —— Windows 一键安装脚本
# 用法：在仓库根目录打开 PowerShell，执行  .\install.ps1
# 若提示禁止运行脚本，先执行：Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

$ErrorActionPreference = "Stop"

$pkgName = "yijing-mentor"
$srcDir = Split-Path -Parent $MyInvocation.MyCommand.Path

$wbRoot = Join-Path $env:USERPROFILE ".workbuddy"
$pluginsDir = Join-Path $wbRoot "plugins\marketplaces\my-experts\plugins"
$marketDir = Join-Path $wbRoot "plugins\marketplaces\my-experts\.codebuddy-plugin"
$marketFile = Join-Path $marketDir "marketplace.json"
$destDir = Join-Path $pluginsDir $pkgName

function Write-Ok($msg)   { Write-Host "[OK] $msg" -ForegroundColor Green }
function Write-Info($msg) { Write-Host "[..] $msg" -ForegroundColor Cyan }
function Write-Warn($msg) { Write-Host "[!] $msg" -ForegroundColor Yellow }

Write-Host ""
Write-Host "=== 易道子 · 易经智慧导师 一键安装 ===" -ForegroundColor Magenta
Write-Host ""

# 1. 校验源目录
if (-not (Test-Path (Join-Path $srcDir ".codebuddy-plugin\plugin.json"))) {
    Write-Error "当前目录不是专家包根目录（缺少 .codebuddy-plugin\plugin.json）。请在解压后的仓库根目录运行本脚本。"
    exit 1
}
Write-Ok "源目录校验通过：$srcDir"

# 2. 复制专家包到插件目录
Write-Info "目标目录：$destDir"
New-Item -ItemType Directory -Force -Path $pluginsDir | Out-Null
if (Test-Path $destDir) {
    Write-Warn "目标已存在，将覆盖同名文件（不会删除其它文件）"
}
# 用 robocopy 复制全部内容（含隐藏目录 .codebuddy-plugin），排除 .git
# robocopy 退出码 0-7 表示成功，>=8 表示出错
New-Item -ItemType Directory -Force -Path $destDir | Out-Null
robocopy $srcDir $destDir /E /XD ".git" /NFL /NDL /NJH /NJS /NP | Out-Null
$rc = $LASTEXITCODE
if ($rc -ge 8) {
    Write-Error "复制失败（robocopy 退出码 $rc）"
    exit 1
}
if (-not (Test-Path (Join-Path $destDir ".codebuddy-plugin\plugin.json"))) {
    Write-Error "复制后校验失败：目标缺少 .codebuddy-plugin\plugin.json"
    exit 1
}
Write-Ok "专家包已复制到插件目录"

# 3. 注册到 marketplace.json
$entry = [ordered]@{
    name        = $pkgName
    source      = "./plugins/$pkgName"
    description = "An I Ching & Guoxue mentor for hexagram divination, interpretation, philosophical teaching, and playful entertainment like daily hexagrams and divination games."
    version     = "1.0.0"
}

if (Test-Path $marketFile) {
    try {
        $json = Get-Content $marketFile -Raw | ConvertFrom-Json
    } catch {
        Write-Error "marketplace.json 解析失败，已停止以免破坏文件：$($_.Exception.Message)"
        exit 1
    }
    if ($null -eq $json.plugins) { $json | Add-Member -NotePropertyName plugins -NotePropertyValue @() }
    $existing = @($json.plugins | Where-Object { $_.name -eq $pkgName })
    if ($existing.Count -gt 0) {
        $existing[0].version = $entry.version
        $existing[0].source = $entry.source
        $existing[0].description = $entry.description
        Write-Ok "已更新 marketplace.json 中的现有条目"
    } else {
        $json.plugins += [pscustomobject]$entry
        Write-Ok "已在 marketplace.json 中新增条目"
    }
} else {
    New-Item -ItemType Directory -Force -Path $marketDir | Out-Null
    $new = [ordered]@{
        name        = "my-experts"
        description = "my-experts marketplace"
        plugins     = @([pscustomobject]$entry)
    }
    [pscustomobject]$new | ConvertTo-Json -Depth 10 | Set-Content $marketFile -Encoding UTF8
    Write-Ok "已新建 marketplace.json 并注册"
}

# 4. 完成
Write-Host ""
Write-Ok "安装完成！请重启 WorkBuddy，在 专家 → 我的专家 中选择「易道子」。"
Write-Host ""
