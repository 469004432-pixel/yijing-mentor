#!/usr/bin/env bash
# 易道子 · 易经智慧导师 —— macOS / Linux 一键安装脚本
# 用法：在仓库根目录执行  chmod +x install.sh && ./install.sh

set -euo pipefail

PKG="yijing-mentor"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WB="${HOME}/.workbuddy"
PLUGINS="${WB}/plugins/marketplaces/my-experts/plugins"
MARKET_DIR="${WB}/plugins/marketplaces/my-experts/.codebuddy-plugin"
MARKET="${MARKET_DIR}/marketplace.json"
DEST="${PLUGINS}/${PKG}"

ok()   { printf '\033[0;32m[OK]\033[0m %s\n' "$1"; }
info() { printf '\033[0;36m[..]\033[0m %s\n' "$1"; }
warn() { printf '\033[0;33m[!]\033[0m %s\n' "$1"; }
err()  { printf '\033[0;31m[ERR]\033[0m %s\n' "$1" >&2; exit 1; }

printf '\n'
printf '=== 易道子 · 易经智慧导师 一键安装 ===\n'
printf '\n'

# 0. 依赖检查：需要 python3 处理 JSON
command -v python3 >/dev/null 2>&1 || err "需要 python3 来更新 marketplace.json，请先安装。"

# 1. 校验源目录
[ -f "${SRC}/.codebuddy-plugin/plugin.json" ] || err "当前目录不是专家包根目录（缺少 .codebuddy-plugin/plugin.json）。请在解压后的仓库根目录运行。"
ok "源目录校验通过：$SRC"

# 2. 复制专家包
info "目标目录：$DEST"
mkdir -p "$PLUGINS"
if [ -d "$DEST" ]; then
  warn "目标已存在，将覆盖同名文件（不会删除其它文件）"
fi
# 用 tar 复制，包含隐藏目录 .codebuddy-plugin，排除 .git 与测试目录
mkdir -p "$DEST"
( cd "$SRC" && tar cf - --exclude='./.git' --exclude='./.install-test-home*' . ) | ( cd "$DEST" && tar xf - )
[ -f "${DEST}/.codebuddy-plugin/plugin.json" ] || err "复制后校验失败：目标缺少 .codebuddy-plugin/plugin.json"
ok "专家包已复制到插件目录"

# 3. 注册到 marketplace.json
python3 - "$MARKET" "$PKG" <<'PY'
import json, os, sys
market, pkg = sys.argv[1], sys.argv[2]
entry = {
    "name": pkg,
    "source": f"./plugins/{pkg}",
    "description": "An I Ching & Guoxue mentor for hexagram divination, interpretation, philosophical teaching, and playful entertainment like daily hexagrams and divination games.",
    "version": "1.0.0",
}
if os.path.exists(market):
    try:
        with open(market, encoding="utf-8") as f:
            data = json.load(f)
    except Exception as e:
        print(f"[ERR] marketplace.json 解析失败，已停止：{e}", file=sys.stderr)
        sys.exit(1)
    plugins = data.setdefault("plugins", [])
    found = [p for p in plugins if p.get("name") == pkg]
    if found:
        found[0].update(entry)
        print("[OK] 已更新 marketplace.json 中的现有条目")
    else:
        plugins.append(entry)
        print("[OK] 已在 marketplace.json 中新增条目")
else:
    os.makedirs(os.path.dirname(market), exist_ok=True)
    data = {"name": "my-experts", "description": "my-experts marketplace", "plugins": [entry]}
    with open(market, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
    print("[OK] 已新建 marketplace.json 并注册")
with open(market, "w", encoding="utf-8") as f:
    json.dump(data, f, ensure_ascii=False, indent=2)
PY
[ $? -eq 0 ] || exit 1

# 4. 完成
printf '\n'
ok "安装完成！请重启 WorkBuddy，在 专家 → 我的专家 中选择「易道子」。"
printf '\n'
