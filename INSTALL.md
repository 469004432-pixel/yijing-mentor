# 易道子 · 易经智慧导师 —— 安装指南

本指南面向想把这个专家包装进 WorkBuddy 的使用者。整个安装只需两步：**放目录** + **注册**。

---

## 方式一：一键安装（推荐）

### Windows

1. 在本仓库页面点 **Code → Download ZIP**，下载并解压（或用 `git clone`）。
2. 进入解压后的目录，**右键 → 使用 PowerShell 打开**（或在地址栏输入 `powershell` 回车）。
3. 执行：

   ```powershell
   .\install.ps1
   ```

   若提示"禁止运行脚本"，先执行一次：

   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   ```

4. 看到 `安装完成` 后重启 WorkBuddy。

### macOS / Linux

1. 下载或克隆本仓库，进入目录。
2. 执行：

   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. 看到 `安装完成` 后重启 WorkBuddy。

> 一键脚本会自动完成：复制专家包到插件目录 + 在 marketplace.json 中注册（已存在则更新版本），并在结尾打印自检结果。脚本不会删除任何已有文件，只会覆盖同名文件。
>
> **配置目录**：脚本优先读取 `WORKBUDDY_CONFIG_DIR` 环境变量，未设置时才用默认的 `~/.workbuddy`（Windows 为 `%USERPROFILE%\.workbuddy`），与 WorkBuddy 官方规则一致。自检输出里的「配置目录」就是实际安装位置。

---

## 方式二：手动安装

### 第 1 步：获取专家包

在仓库页面点 **Code → Download ZIP** 解压，或：

```bash
git clone https://github.com/469004432-pixel/yijing-mentor.git
```

解压/克隆后应得到一个包含 `.codebuddy-plugin/`、`agents/`、`avatars/` 的目录。

### 第 2 步：放到专家目录

把整个 `yijing-mentor/` 目录复制到 WorkBuddy 的「我的专家」插件目录：

| 系统 | 目标目录 |
|------|----------|
| Windows | `C:\Users\<你的用户名>\.workbuddy\plugins\marketplaces\my-experts\plugins\` |
| macOS / Linux | `~/.workbuddy/plugins/marketplaces/my-experts/plugins/` |

放好后路径应形如：

```
...\my-experts\plugins\yijing-mentor\.codebuddy-plugin\plugin.json
```

### 第 3 步：注册使其可见

编辑同级的 marketplace 清单文件：

| 系统 | 清单文件 |
|------|----------|
| Windows | `%USERPROFILE%\.workbuddy\plugins\marketplaces\my-experts\.codebuddy-plugin\marketplace.json` |
| macOS / Linux | `~/.workbuddy/plugins/marketplaces/my-experts/.codebuddy-plugin/marketplace.json` |

在 `plugins` 数组里加入一项（若已有其它条目，用逗号分隔、不要破坏 JSON 结构）：

```json
{
  "name": "yijing-mentor",
  "source": "./plugins/yijing-mentor",
  "description": "An I Ching & Guoxue mentor for hexagram divination, interpretation, philosophical teaching, and playful entertainment like daily hexagrams and divination games.",
  "version": "1.0.0"
}
```

若该文件不存在，可新建，内容为：

```json
{
  "name": "my-experts",
  "description": "my-experts marketplace",
  "plugins": [
    {
      "name": "yijing-mentor",
      "source": "./plugins/yijing-mentor",
      "description": "An I Ching & Guoxue mentor for hexagram divination, interpretation, philosophical teaching, and playful entertainment like daily hexagrams and divination games.",
      "version": "1.0.0"
    }
  ]
}
```

> 若你本机装有 WorkBuddy 的 expert-manager 技能，也可直接用其 `register_expert.py <expert-dir>` 命令自动完成第 3 步。

### 第 4 步：重启并使用

重启 WorkBuddy → 左侧栏 **专家 → 我的专家** → 选择 **「易道子 · 易经智慧导师」** 即可对话。

---

## 验证安装

在 WorkBuddy 里打开「易道子」，输入：

> 来一卦今日运势，看看今天宜什么

若能正常起卦并给出带依据的解读，说明安装成功。

---

## 常见问题

**Q：装了之后，专家中心里搜不到「易道子」？**
A：按下面顺序排查，前两条覆盖了绝大多数情况：

1. **有没有彻底重启 WorkBuddy？** 必须是完全退出程序再打开（不是新建任务、不是刷新窗口）。专家列表只在启动时扫描一次，不重启一定看不到。
2. **装到了哪个配置目录？** 看一键脚本自检输出里的「配置目录」一行。如果你的 WorkBuddy 设置了 `WORKBUDDY_CONFIG_DIR`，专家必须装到那个目录下才生效；装到默认 `~/.workbuddy` 是看不到的。脚本现在会自动读这个变量，重跑一次即可。
3. **marketplace.json 注册成功了吗？** 自检应打印 `marketplace.json 已注册：./plugins/yijing-mentor`。若没有，检查该文件是否能被 JSON 解析器读取（`python3 -m json.tool <文件>`），且 `source` 指向的目录里确有 `.codebuddy-plugin/plugin.json`。
4. **是不是装到了别的机器/别的账号？** 专家是本机安装、对当前 Windows 用户生效，不会同步到别的电脑或账号。别人要在自己的机器上各自跑一遍安装脚本。

> 重要认知：GitHub 仓库只是**源码分发**，它不会自动出现在任何人的 WorkBuddy 专家中心。专家中心只显示「本机已安装并注册」的专家，所以每个人都需要自己安装一次 + 重启。

**Q：为什么我重启了还是看不到？**
A：把一键脚本末尾「安装自检」的几行输出（配置目录 + 两条 OK）发出来，就能定位是包没到位、注册没写进、还是目录不对。这三行是专门为此设计的。

**Q：一键脚本提示权限不足？**
A：Windows 用管理员 PowerShell 重试；macOS/Linux 确认对 `~/.workbuddy` 目录有写权限。

**Q：Windows 提示"禁止运行脚本"？**
A：在脚本所在目录执行 `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`，只对当前窗口生效，不改系统设置。

**Q：怎么更新到新版本？**
A：重新下载最新版，再跑一次一键脚本即可（会覆盖同名文件并更新 marketplace.json 里的版本号）。

**Q：怎么卸载？**
A：删除 `...\my-experts\plugins\yijing-mentor\` 目录，并从 marketplace.json 的 `plugins` 数组中移除对应条目，重启 WorkBuddy。

---

## 使用边界提示

本专家包用于《易经》文化学习与决策启发，不作吉凶定论；涉及健康、法律、重大财务事项请同时咨询专业人士，风水堪舆建议不替代专业勘察。详见仓库 README 的「使用边界」章节。
