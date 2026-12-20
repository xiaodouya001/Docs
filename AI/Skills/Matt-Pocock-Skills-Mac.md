# Matt Pocock 技能快速入门｜macOS 和 Windows

同一间会议室，上一场 10 点结束，下一场能从 10 点开始吗？用 `grill-me` 把“不能重复预订”问清楚，再决定怎样写代码。

## 先选工作流

```text
个人电脑   Codex 主力编辑和 AI 开发 → Cursor 辅助复核（可选）→ Codex 修正
           VS Code 仅作可选普通编辑器，不使用 AI 或 Copilot

公司电脑   VS Code 看代码、开终端 → OpenCode 开发 → 人工检查差异
```

两条路线各自独立，macOS 和 Windows 都适用。每台电脑按当前用户安装一次，各项目共用。个人电脑无需为 Cursor 或 VS Code 再装一套技能。公司电脑只使用获批的工具、模型和软件源，代码、日志和对话留在获批环境内。

## 1. 安装与检查

在仓库外打开终端（macOS 用“终端”，Windows 用 PowerShell）。以下命令在终端执行。只选本机对应的路线。

### 个人电脑 · Codex 官方插件

先用已安装的 Codex CLI 检查现状。

```sh
codex plugin marketplace list
codex plugin list
```

按 [Matt Pocock 官方安装说明](https://github.com/mattpocock/skills#installation-30-second-setup) 操作。市场已有 `mattpocock` 就跳过第一行，插件已安装就跳过第二行。列表中仅显示可用不代表已安装。旧版手动副本要先核对来源并保留自己的改动，再移除重复项。

```sh
codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock
```

再次运行上面的两条列表命令，确认市场来源为 `mattpocock/skills`，插件已安装并启用。重启 Codex 后新建会话。插件由 Codex 管理，启动时检查更新。若 CLI 不认识命令，先检查 `codex plugin --help` 和版本。安装失败时保留报错，不再叠加其他安装方式。

### 公司电脑 · VS Code + OpenCode

在 VS Code 的“终端 → 新建终端”中，确认公司允许使用 Node.js、npx 和上游软件源后，按 [上游的其他代理安装方式](https://github.com/mattpocock/skills) 和 [Skills CLI 用户级选项](https://github.com/vercel-labs/skills) 执行。

```sh
npx skills@latest add mattpocock/skills -a opencode -g
npx skills@latest list -a opencode -g
```

`-g` 指当前用户。选择整套技能，包含 `grill-me`、`grilling` 和 `setup-matt-pocock-skills`。检查列表，再在终端运行 `opencode`。如果公司限制外部来源，请使用管理员批准的分发渠道。无需安装个人路线的 Codex 插件。

## 2. 第一次调用

在仓库外建两个同级空文件夹 `skills-test-a` 和 `skills-test-b`。先在 A 启动新会话。下面的内容输入代理对话框。

- **个人电脑**　在 Codex 输入 `$`，选择 `mattpocock-skills:grill-me`，也可用 `/skills` 查找。若依赖没有加载，可在提示开头同时点名 `$mattpocock-skills:grill-me` 和 `$mattpocock-skills:grilling`。
- **公司电脑**　在 OpenCode 输入“请用 skill 工具加载 grill-me”，再接下方示例。

```text
请使用 grill-me 帮我梳理会议室预订需求。同一间会议室不能重复预订。
用中文每次只问一个关键问题，给出建议答案，等我回答再继续。
只讨论需求，不写文件，不执行命令。
```

> **代理**　上一场 10 点结束，下一场能从 10 点开始吗？我建议允许，两场没有重叠。
> 
> **你**　允许。结束和开始时间相同不算冲突。
> 
> **代理**　如果两人同时抢订同一时段呢？我建议只保留先成功的那笔。

## 3. 换项目验证

在 B 另开新会话，重复调用。两个目录都不放项目技能，也不用初始化项目。

| 工具 | 在 A 和 B 分别检查 |
| --- | --- |
| Codex | 查看技能详情或读取记录，核对来源为同一 `mattpocock-skills@mattpocock` 插件及其技能文件。 |
| OpenCode | 展开 `skill` 工具结果，核对技能 ID 和同一用户级基础目录，参见 [OpenCode 技能说明](https://opencode.ai/docs/skills/)。 |

`grill-me` 会转交给 `grilling`。分别记录实际加载的技能。只有名称或追问内容时，记为“来源未核实”。若来源指向旧副本，先检查重复安装。初次体验无需运行会写入项目文件的 `setup-matt-pocock-skills`。

## 4. 实战交接

先确认需求。同一工作目录一次只让一个代理写文件，审阅者只提意见。

### 个人电脑

1. 交给 Codex：“允许相邻时段，拒绝重叠。请实现并补测试，列出改动文件和测试结果，不提交。”
2. 等 Codex 停止写入，按需用 Cursor 辅助只读复核：“检查当前差异，重点看跨时段重叠、相邻边界和并发抢订。列出文件、行号和漏测场景，不改文件。”也可直接人工检查。
3. 将确认的问题交回 Codex：“补上两个请求同时预订的测试，确认只有一个成功，报告结果。”核对差异和测试输出。

### 公司电脑

1. 交给 OpenCode：“只改预订校验和相关测试，允许相邻时段，拒绝重叠。完成后报告差异和测试结果，不提交。”
2. 在 VS Code 人工检查差异。另开 OpenCode 只读审阅会话：“只审查上轮差异，检查 9–10 点与 10–11 点能否共存、9:30–10:30 是否被拒绝。只报告问题，不写文件。”
3. 人工确认后回到原会话修正，再复查测试结果。
