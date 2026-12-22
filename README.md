# 易道子 · 易经智慧导师

将《易经》蒸馏而成的 AI 专家，贯通象数与义理两派，既能起卦解卦，又能讲授义理、启发人生决策。

> **一键安装**：Windows 执行 `.\install.ps1`，macOS / Linux 执行 `./install.sh`，重启 WorkBuddy 即可使用。完整步骤见 [INSTALL.md](INSTALL.md)。

## 类型

Agent 型（单个 AI 专家），分类：行业顾问。

## 核心能力

- **起卦**：金钱卦、数字卦（梅花易数）、大衍筮法、时间卦，输出本卦 / 动爻 / 变卦 / 互卦，含爻序、动爻、体用判定等规则细化，保证准确。
- **解卦**：综合卦辞、爻辞、象传、变卦、互卦、错卦、综卦、体用生克，一次性给出分层完整、判词明确的解读；附 64 卦卦辞速查 + 核心爻辞速查，引用零编造；错综卦按规则当场推导并附 64 卦错综配对速查表；含应期判定，给"何时"的时间方向。
- **义理讲授**：八卦卦德、六十四卦卦序、核心爻辞、十翼哲学，融通象数与义理；配易经成语典故，增文化厚度。
- **易经起名**：以五行八卦为据，定用神、选卦义、配字义，为人名、字号、品牌名起雅正有据之名。
- **决策启发**：把"时"与"位"映射到现实困境，给可执行思路，而非空泛吉凶断言。
- **诸子贯通**：解卦、讲授时据卦象精准带出《论语》《道德经》《黄帝内经》《孙子兵法》等经典要旨，有学术根脉。
- **风水堪舆**：以易经阴阳、五行、八卦、干支为根，据体用五行定方位、布局、择时，作环境助力参考，不替代专业勘察。
- **现代语境应用**：将易理翻译成职场、情绪、时间管理等现代生活做法，直接可做。
- **卦气与择时**：八卦配五行方位、十二月消息卦气，判断时机宜进宜守，提供择时择日方向；含干支排盘规则，具体干支以排盘工具为准。
- **流派解卦**：义理、象数、六爻三派路径，用户可选或智能匹配，主次分明不混用。
- **五行应用落地**：体用生克配套色、数、方位、配饰等助力建议，可辅可助。
- **六亲神应（六爻进阶）**：据六亲定人事、用神强弱、原神忌神判得失，与体用互证，更精准。
- **易医同源**：卦象对脏腑养生，健康问卦落地养护与防微杜渐，不替代诊疗。
- **国学观照**：解卦联动儒、道、兵、医，以国学全局观照其理势。
- **娱乐玩法**：每日一卦、周运/月运、周月运对比、趣味抽签、卦象人格、易经冷知识、配对游戏、翻牌抽奖、金句文案（9 种）。
- **互动参与玩法**：卦象猜猜猜、代入式起卦解、卦象故事接龙、解卦小测验、一卦多解、易经学习打卡，边玩边学、确有收获。

## 使用示例

- 我想起一卦问事，请帮我起卦并解读
- 来一卦今日运势，看看今天宜什么
- 看看这周的运势如何 / 对比这周和下周
- 帮我讲讲乾卦和坤卦的卦义与人生启示
- 我正面临一个两难选择，请用易经的思路帮我分析
- 测测我的卦象人格 / 抽一签玩玩 / 讲点易经冷知识
- 给我一句易经金句当签名 / 翻一卦看看
- 玩个卦象猜猜猜 / 考考我 / 带我易经学习打卡 / 这卦换个角度多解解
- 帮我用易经五行起个名字 / 给品牌起个有卦义的名字
- 我想布置书房/办公位，用易经风水给点方位建议

## 头像

头像已生成在 `avatars/expert.png`。如需替换：PNG/JPG，512×512，≤500KB。

## 安装（给使用者）

### 方式一：一键安装（推荐）

Windows（PowerShell）：

```powershell
.\install.ps1
```

若提示禁止运行脚本，先执行一次 `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`。

macOS / Linux：

```bash
chmod +x install.sh && ./install.sh
```

脚本会自动复制专家包并在 `marketplace.json` 中注册。完成后重启 WorkBuddy。

### 方式二：手动安装

1. 获取数据：仓库页面 **Code → Download ZIP** 解压，或
   `git clone https://github.com/469004432-pixel/yijing-mentor.git`
2. 将整个 `yijing-mentor/` 目录复制到 WorkBuddy 专家目录：
   - Windows：`%USERPROFILE%\.workbuddy\plugins\marketplaces\my-experts\plugins\`
   - macOS / Linux：`~/.workbuddy/plugins/marketplaces/my-experts/plugins/`
3. 在 `my-experts/.codebuddy-plugin/marketplace.json` 的 `plugins` 数组加入一条（文件不存在则新建）：

```json
{
  "name": "yijing-mentor",
  "source": "./plugins/yijing-mentor",
  "description": "An I Ching & Guoxue mentor for hexagram divination, interpretation, philosophical teaching, and playful entertainment like daily hexagrams and divination games.",
  "version": "1.0.0"
}
```

新建文件时完整内容：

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

> 第 3 步是关键，不注册的话专家中心看不到。若装有 expert-manager 技能，可用 `register_expert.py <expert-dir>` 一键替代手动改 JSON。

4. 重启 WorkBuddy → 专家 → 我的专家 → 选择「易道子」。

详细指南、验证方法与常见问题见 [INSTALL.md](INSTALL.md)。

## 打包分享

```bash
python scripts/package_expert.py <expert-dir> <output-dir>
```

## 目录结构

```
yijing-mentor/
├── .codebuddy-plugin/plugin.json   # 展示信息与注册元数据
├── agents/yijing-mentor.md         # 专家角色、流程、输出模板与边界
├── avatars/expert.png              # 头像（512×512，≤500KB）
├── README.md                       # 本说明
├── INSTALL.md                      # 安装指南
├── install.ps1                     # Windows 一键安装
└── install.sh                      # macOS / Linux 一键安装
```

## 版本

- **1.0.0**：起卦解卦、义理讲授、起名、决策启发、诸子贯通、风水堪舆、娱乐与互动玩法。

## 使用边界

解卦与运势内容用于文化学习与决策启发，不作吉凶定论；涉及健康、法律、重大财务事项请同时咨询专业人士，风水布局不替代专业勘察。
