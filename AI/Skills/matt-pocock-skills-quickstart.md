# Matt Pocock skills Quickstart｜macOS 和 Windows

同一间会议室，上一场 10 点结束，下一场能从 10 点开始吗？用 `grill-me` 把“不能重复预订”问清楚，再决定怎样写代码。

## 先选 workflow

```text
个人电脑   Codex 主力编辑和 AI 开发 → Cursor 辅助复核（可选）→ Codex 修正
           VS Code 仅作可选普通编辑器，不使用 AI 或 Copilot

公司电脑   VS Code 看代码、开 terminal → OpenCode 开发 → 人工检查 diff
```

两条路线各自独立，macOS 和 Windows 都适用。每台电脑按当前用户安装一次，各项目共用。个人电脑无需为 Cursor 或 VS Code 再装一套 skills。公司电脑只使用获批的工具、model 和 registry，代码、log 和对话留在获批环境内。

## 1. 安装与检查

在 repo 外打开 terminal（macOS 用“终端”，Windows 用 PowerShell）。以下 command 在 terminal 执行。只选本机对应的路线。

### 个人电脑 · Codex 官方 plugin

先用已安装的 Codex CLI 检查现状。

```sh
codex plugin marketplace list
codex plugin list
```

按 [Matt Pocock 官方安装说明](https://github.com/mattpocock/skills#installation-30-second-setup) 操作。marketplace 已有 `mattpocock` 就跳过第一行，plugin 已安装就跳过第二行。列表中仅显示可用不代表已安装。旧版手动副本要先核对来源并保留自己的改动，再移除重复项。

```sh
codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock
```

再次运行上面的两条列表 command，确认 marketplace 来源为 `mattpocock/skills`，plugin 已安装并启用。重启 Codex 后新建 session。plugin 由 Codex 管理，启动时检查更新。若 CLI 不认识 command，先检查 `codex plugin --help` 和版本。安装失败时保留报错，不再叠加其他安装方式。

### 公司电脑 · VS Code + OpenCode

无需安装个人路线的 Codex plugin。公司允许 Node.js、npx 和上游 registry 时，用下面的在线安装。否则用解压包复制安装。两种方式只选一种，不要叠加。

#### 允许 npx 时

在 VS Code 的“终端 → 新建终端”中，按 [上游的其他 agent 安装方式](https://github.com/mattpocock/skills) 和 [Skills CLI 用户级选项](https://github.com/vercel-labs/skills) 执行。

```sh
npx skills@latest add mattpocock/skills -a opencode -g
npx skills@latest list -a opencode -g
```

`-g` 指当前用户。选择整套 skills，包含 `grill-me`、`grilling` 和 `setup-matt-pocock-skills`。检查列表，再在 terminal 运行 `opencode`。

#### 下载解压包后复制

公司电脑上的解压和复制不需要 npx、npm registry，也不需要再访问 GitHub。本 repo 不附带 skills 压缩包。请直接下载上游 [mattpocock/skills](https://github.com/mattpocock/skills) 的 source archive。已核对该 ZIP 含有复制所需的 skill 文件夹。

1. 取得 ZIP。可在公司电脑下载；若这台电脑不能访问下载地址，就在能下载的环境取得后，再把 ZIP 拷到公司电脑。
   - 当前 main：[skills main ZIP](https://github.com/mattpocock/skills/archive/refs/heads/main.zip)
   - 或打开 [mattpocock/skills](https://github.com/mattpocock/skills)，点 **Code → Download ZIP**
   - 若要固定版本，到 [Releases](https://github.com/mattpocock/skills/releases) 下载对应 tag 的 Source code (zip)
2. 解压 ZIP。顶层目录名通常是 `skills-main`；tag 包则是 `skills-<version>`。进入同时包含 `engineering` 和 `productivity` 的 `skills` 目录。
3. 只复制这两个目录里带 `SKILL.md` 的完整 skill 文件夹。不要只复制 Markdown，不要复制 `engineering/README.md` 或 `productivity/README.md`，也不要把 `engineering`、`productivity` 整层当成一个 skill。`setup-matt-pocock-skills` 还依赖同目录里的其他文件，所以必须复制整个文件夹。
4. 把这些 skill 文件夹粘贴到当前用户的目标目录。`~` 是当前用户的 home directory，见 [OpenCode skills 说明](https://opencode.ai/docs/skills/)。当前公司在线安装使用 Skills CLI 的 `-g`，对应目录是 `~/.agents/skills/`，见 [Skills CLI 支持的 agent](https://github.com/vercel-labs/skills/blob/main/docs/agents.md)。OpenCode 也会搜索该目录。只放这一处，避免同一 skill ID 出现两份。

| 系统 | 目标目录 | 怎样打开 |
| --- | --- | --- |
| macOS | `~/.agents/skills/` | Finder 按 **⇧ ⌘ G**，粘贴该路径后回车。目录不存在时，先在“终端”执行 `mkdir -p "$HOME/.agents/skills"`。 |
| Windows | `%USERPROFILE%\.agents\skills\` | 文件资源管理器地址栏粘贴该路径后回车。目录不存在时，先在 PowerShell 执行 `New-Item -ItemType Directory -Force -Path "$HOME\.agents\skills"`。 |

同名文件夹先跳过，避免覆盖自己改过的版本。复制完成后，目标目录中应能直接看到 `grill-me`、`grilling`、`setup-matt-pocock-skills` 这些 skill 文件夹，而不是再套一层 `engineering` 或 `productivity`。

5. 先核对这些文件存在：

```text
macOS    ~/.agents/skills/grill-me/SKILL.md
         ~/.agents/skills/grilling/SKILL.md
         ~/.agents/skills/setup-matt-pocock-skills/SKILL.md

Windows  %USERPROFILE%\.agents\skills\grill-me\SKILL.md
         %USERPROFILE%\.agents\skills\grilling\SKILL.md
         %USERPROFILE%\.agents\skills\setup-matt-pocock-skills\SKILL.md
```

macOS 可在“终端”执行：

```sh
ls "$HOME/.agents/skills/grill-me/SKILL.md" \
   "$HOME/.agents/skills/grilling/SKILL.md" \
   "$HOME/.agents/skills/setup-matt-pocock-skills/SKILL.md"
```

Windows 可在 PowerShell 执行：

```powershell
Get-Item "$HOME\.agents\skills\grill-me\SKILL.md",
         "$HOME\.agents\skills\grilling\SKILL.md",
         "$HOME\.agents\skills\setup-matt-pocock-skills\SKILL.md"
```

然后新开 OpenCode session，按第 2 节做第一次调用。展开 `skill` 工具结果，确认加载的是 `grill-me`，且来源目录是上面的用户级目录。复制安装后不要再跑 `npx skills list`。

## 2. 第一次调用

在 repo 外建两个同级空文件夹 `skills-test-a` 和 `skills-test-b`。先在 A 启动新 session。下面的内容输入 agent 的 chat。

- **个人电脑**　在 Codex 输入 `$`，选择 `mattpocock-skills:grill-me`，也可用 `/skills` 查找。若 dependency 没有加载，可在提示开头同时点名 `$mattpocock-skills:grill-me` 和 `$mattpocock-skills:grilling`。
- **公司电脑**　在 OpenCode 输入“请用 skill 工具加载 grill-me”，再接下方示例。

```text
请使用 grill-me 帮我梳理会议室预订需求。同一间会议室不能重复预订。
用中文每次只问一个关键问题，给出建议答案，等我回答再继续。
只讨论需求，不写文件，不执行 command。
```

> **agent**　上一场 10 点结束，下一场能从 10 点开始吗？我建议允许，两场没有重叠。
> 
> **你**　允许。结束和开始时间相同不算冲突。
> 
> **agent**　如果两人同时抢订同一时段呢？我建议只保留先成功的那笔。

## 3. 换项目验证

在 B 另开新 session，重复调用。两个目录都不放 project skill，也不用 initialize 项目。

| 工具 | 在 A 和 B 分别检查 |
| --- | --- |
| Codex | 查看 skill 详情或读取记录，核对来源为同一 `mattpocock-skills@mattpocock` plugin 及其 skill file。 |
| OpenCode | 展开 `skill` 工具结果，核对 skill ID 和同一用户级基础目录。复制安装时应指向 `~/.agents/skills/`（Windows 为 `%USERPROFILE%\.agents\skills\`），参见 [OpenCode skills 说明](https://opencode.ai/docs/skills/)。 |

`grill-me` 会转交给 `grilling`。分别记录实际加载的 skill。只有名称或追问内容时，记为“来源未核实”。若来源指向旧副本，先检查重复安装。初次体验无需运行会写入项目文件的 `setup-matt-pocock-skills`。

## 4. 实战交接

先确认需求。同一 working directory 一次只让一个 agent 写文件，reviewer 只提意见。

### 个人电脑

1. 交给 Codex：“允许相邻时段，拒绝重叠。请实现并补 test，列出改动文件和 test 结果，不 commit。”
2. 等 Codex 停止写入，按需用 Cursor 辅助只读复核：“检查当前 diff，重点看跨时段重叠、相邻 boundary 和并发抢订。列出文件、行号和漏测场景，不改文件。”也可直接人工检查。
3. 将确认的问题交回 Codex：“补上两个请求同时预订的 test，确认只有一个成功，报告结果。”核对 diff 和 test 输出。

### 公司电脑

1. 交给 OpenCode：“只改预订校验和相关 test，允许相邻时段，拒绝重叠。完成后报告 diff 和 test 结果，不 commit。”
2. 在 VS Code 人工检查 diff。另开 OpenCode 只读 review session：“只审查上轮 diff，检查 9–10 点与 10–11 点能否共存、9:30–10:30 是否被拒绝。只报告问题，不写文件。”
3. 人工确认后回到原 session 修正，再复查 test 结果。
