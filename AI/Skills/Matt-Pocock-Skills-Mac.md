# MacBook 上离线安装 Matt Pocock Skills

适用于 macOS 上的 VS Code + GitHub Copilot。以个人安装为例，所有本地项目都能用，业务仓库里不会多出技能文件。全程无需 Git、Node.js、管理员权限或在线插件市场。

**先确认手里有两样东西**：这份指南和 Matt Pocock 的技能压缩包。只上传本文可以在 GitHub 上阅读，无法仅凭本文安装整套技能。离线指复制安装这一步。使用 Copilot 云端模型仍需登录并连接公司允许的服务。

## 1. 在能访问上游的环境准备文件

如果公司已经分发了审核过的 ZIP，直接跳到第 2 节。

1. 打开 [mattpocock/skills](https://github.com/mattpocock/skills)，点击绿色 **Code → Download ZIP**。也可[下载 main 分支 ZIP](https://github.com/mattpocock/skills/archive/refs/heads/main.zip)。Safari 若自动解压，在“下载”里找 `skills-main` 文件夹。
2. 在公司允许访问的 GitHub 仓库中，点 **Add file → Upload files**，拖入本 Markdown 文件，点 **Commit changes**。已有 README 的仓库可保留当前文件名。新建的专用仓库可把本文改名为 `README.md`，让首页直接显示指南。
3. 如果公司批准通过该仓库分发第三方代码，按仓库许可保留原始文件和许可信息，把经审核的 ZIP 一并上传，并在提交说明里记下上游版本。若该仓库只允许放文档，就在本文顶部写明公司内部软件库中的 ZIP 下载位置。
4. 在公司 Mac 上用浏览器打开仓库，点 ZIP 文件，再点 **Download raw file** 或下载图标。若使用内部软件库，从那里取包即可。不需要让 Copilot 访问 GitHub。

> 建议保存已审核的原始 ZIP。上面的 main 下载链接会随上游更新，不能保证下次下载到同一版本。

## 2. 用 Finder 安装到当前用户

### 打开来源目录

双击 ZIP 解压，进入 **skills-main → skills**。如果解压后的外层文件夹名称不同，找到同时包含 `engineering` 和 `productivity` 的那一层即可。保留这个窗口。

### 打开安装目录

1. 在 Finder 中按 **⌘ N** 打开第二个窗口，再按 **⇧ ⌘ G**（前往文件夹）。
2. 粘贴下面这一行，按回车。

   ```text
   ~/.copilot/skills/
   ```

3. 如果提示找不到目录，按 **⌘ 空格**，输入“终端”并打开。复制下面两行，粘贴后按回车。第一行仅创建缺少的目录，第二行用 Finder 打开它。

   ```bash
   mkdir -p "$HOME/.copilot/skills"
   open "$HOME/.copilot/skills"
   ```

### 复制两次

| 在来源窗口打开 | 复制什么 | 粘贴到 |
| --- | --- | --- |
| `skills-main/skills/engineering/` | 按 ⌘ A、⌘ C，复制里面所有技能文件夹 | 在目标窗口按 ⌘ V |
| `skills-main/skills/productivity/` | 同样复制里面所有技能文件夹 | 在同一个目标窗口按 ⌘ V |

遇到同名文件夹先选“跳过”，避免覆盖自己改过的版本。**复制分类里面的技能文件夹，保留每个技能的完整内容。** 不要只拿单独的 Markdown 文件。

打开目标窗口确认能逐层找到下面三个文件。Finder 中可按 **⌘ ⇧ .** 显示或隐藏以点开头的目录。

```text
~/.copilot/skills/grill-me/SKILL.md
~/.copilot/skills/grilling/SKILL.md
~/.copilot/skills/setup-matt-pocock-skills/SKILL.md
```

如果路径中夹着 `engineering/` 或 `productivity/`，把里面的技能文件夹移到 `~/.copilot/skills/` 下。`grill-me` 会用到 `grilling`，所以两者都要保留。

## 3. 在 Copilot 里做一次不改代码的测试

1. 打开 VS Code，选择 **File → Open Folder…**，先打开一个本地测试文件夹。
2. 按 **⇧ ⌘ P**，输入并执行 `Developer: Reload Window`。
3. 打开 Copilot Chat，新建会话。选择 **Copilot**，如果界面有模式菜单，选 **Agent**。点击输入框附近的模型名，从公司已开放的模型中选一个支持工具调用的模型。
4. 手动输入 `/grill`，在候选列表里选 **grill-me**。再粘贴下面的内容并发送。

   ```text
   我想做一个会议室预订工具，同一间会议室不能重复预订。
   请用中文每次只追问一个关键问题，并给出你建议的答案。
   这次只讨论需求，不写文件，不执行命令。
   ```

**成功标志**：菜单中能选到 `/grill-me`，发送后能在聊天的技能或工具活动中看到加载记录，随后收到一个具体问题。仅凭模型会追问，无法确认技能已经加载。

**试另一个模型**：新建会话，点模型名换成另一个可用模型，再选择同一个技能并发送同样的问题。无需重新复制文件。若只能选 Auto 或没有预期模型，检查公司开放的模型范围。

## 4. 在实际项目里使用

先用 VS Code 打开项目根目录。工程类技能建议每个仓库初始化一次。初始化可能写入项目配置，首次可以在测试分支试用。

在输入框选取以下命令，再输入要求。

```text
/setup-matt-pocock-skills
使用本地 Markdown 管理任务，不连接外部工单系统。
设计文档放 docs/design，架构决策放 docs/adr，任务放 docs/tasks。
用中文与我交流，项目文档使用英文。
先列出准备创建或修改的文件，等我确认后再写入。不要提交或推送。
```

初始化完成后，根据需要单独使用下面的命令。先从第一条开始，讨论清楚再进入下一步。

| 想做什么 | 在 Copilot Chat 里输入 |
| --- | --- |
| 梳理需求和边界 | `/grill-with-docs 请逐项确认预订冲突、取消和超时规则，先讨论再更新文档。` |
| 形成规格说明 | `/to-spec 把当前讨论整理成英文规格和可验证的验收标准，只保存在本地。` |
| 拆成开发任务 | `/to-tickets 按可独立验证的功能拆分，标明依赖和测试场景，只生成本地任务。` |
| 评审已有代码 | `/improve-codebase-architecture 只评审预订模块，列出最值得改的三个问题和对应代码位置，先不修改源码。` |

## 5. 如果没有看到技能

| 现象 | 处理方式 |
| --- | --- |
| 输入 `/` 没有看到技能 | 确认当前是 Copilot 会话。在命令面板搜索 `Chat: Configure Skills` 查看识别结果，再检查第 2 节的三个完整路径。 |
| 能看到 grill-me，看不到 grilling | 部分辅助技能只供模型调用，不一定出现在斜杠菜单中。先确认文件存在。 |
| 个人目录没生效 | 在测试项目根目录新建 `.github/skills/`，把 `grill-me` 和 `grilling` 两个完整目录复制进去，新建会话重试。不要把测试副本提交到业务仓库。 |
| 个人和项目目录都无效 | 核对公司分发的 VS Code 和 Copilot 版本，请管理员确认是否允许本地 Agent Skills。 |
| 菜单可用，但执行失败 | 查看聊天里的工具错误。需要命令行、外部工单系统或子代理的步骤取决于公司授权和本机环境。先用第 3 节的纯对话例子定位问题。 |

**更新或卸载**：更新前把旧技能目录备份到技能扫描目录之外，再替换对应文件夹。卸载时只移走本次复制的文件夹，保留其他技能和项目文档。

**如果改用 OpenCode**：将同一批完整技能文件夹放到个人目录 `~/.agents/skills/` 或项目目录 `.opencode/skills/`。只用 Copilot 时不需要这一步。

## 官方参考

- [Matt Pocock Skills 使用说明和最新命令](https://github.com/mattpocock/skills)
- [VS Code Agent Skills 目录、调用与验证](https://code.visualstudio.com/docs/agent-customization/agent-skills)
- [GitHub 网页上传文件](https://docs.github.com/en/repositories/working-with-files/managing-files/adding-a-file-to-a-repository)
- [OpenCode 技能目录](https://opencode.ai/docs/skills/)
