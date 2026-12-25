# Matt Pocock skills Handbook

这份说明根据 [mattpocock/skills](https://github.com/mattpocock/skills) 的官方 README 和各 skill 文档整理，用来回答一件事：常用 skills 分别是干什么的，什么时候该用哪一个。

skill 本身是给编程 agent 读的步骤说明。你在对话里点名一个 skill，agent 按那份说明做事。安装方法见同目录的 [Quickstart](./matt-pocock-skills-quickstart.md)，以及上游 repo 的 [Installation](https://github.com/mattpocock/skills#installation-30-second-setup)。公司电脑也可以按 Quickstart 下载上游 source archive，解压后运行本 repo 的复制脚本，把 skill 文件夹放到用户级目录。

## 先记住三件事

1. **有的 skill 只能你手动启动（user-invoked skill）。** 例如 `grill-me`、`to-spec`、`implement`。agent 不会自己拿来用。
2. **有的 skill 可以由 model 自动启动（model-invoked skill）。** 例如 `grilling`、`tdd`、`code-review`。你点名可以，任务对得上时 agent 也可以自己用。
3. **一个 user-invoked skill 可以调用 model-invoked skill，但不会再去调用另一个 user-invoked skill。** `grill-me` 会去跑 `grilling`。`grill-with-docs` 会去跑 `grilling` 和 `domain-modeling`。

不确定该用哪个时，先输入 `/ask-matt`，再用平常的话描述你现在的情况。它只告诉你下一步该输入什么，不会自己开始干活。

## 按场景选

| 你现在的情况 | 用哪个 |
| --- | --- |
| 这个 repo 还没 config issue 位置和 domain docs 位置 | `setup-matt-pocock-skills` |
| 有个想法，还没想清楚，也不在某个代码 repo 里 | `grill-me` |
| 已经在 repo 里，准备改一处，一次 session 能谈完 | `grill-with-docs` |
| 事情太大，一次 session 装不下，路线也还不清楚 | `wayfinder` |
| 已经谈妥，而且一次就能做完 | `implement` |
| 已经谈妥，但要跨多次 session | 先 `to-spec`，再 `to-tickets`，然后逐个 `implement` |
| spec 已经拆成多张 ticket，想一次并行做完 | `implement-spec` |
| 别人报来的 bug 或需求 | `triage` |
| 有一个说得清的 bug，需要查 root cause | `diagnosing-bugs` |
| 想定期看看代码结构哪里该收紧 | `improve-codebase-architecture` |
| 没听懂 agent 刚才说的话 | `wait-what` |
| 工作要换工具、换目录，或交给别人 | `handoff` |

## 每个 repo 先做一次

### `setup-matt-pocock-skills`

给当前 repo 写 config，让后面的 engineering skills 知道三件事：issue 放哪里，triage labels 叫什么，domain docs 放哪里。

它先查看 repo，再问你确认，然后才写入。常见结果是 `docs/agents/issue-tracker.md`、`docs/agents/domain.md`，以及 `AGENTS.md` 或 `CLAUDE.md` 里的 `## Agent skills` 段。只有安装了 `triage` 时，才会再写 `docs/agents/triage-labels.md`。

它不创建 `GLOSSARY.md`，也不创建 `docs/adr/`。那些文件要等真正定下术语或决定时再写。只有要换 issue tracker，或要从头再配时，才需要重跑。

## 把想法问清楚

### `grill-me`

对一个还很松的想法做追问，直到你可以拍板。它不需要 repo，也不写文件。结果只留在对话里。

适合功能想法、产品方向，甚至非代码的决定。已经能把事情说得很精确时，就不必再问。谈完后，如果这是软件改动，可以把同一段对话交给 `to-spec`。

### `grilling`

这是追问本身的规则。`grill-me`、`grill-with-docs`、`triage`、`wayfinder` 都会用到它。

它把计划看成一棵 design tree。每一轮只问前提已经清楚的问题，每题附上建议答案，等你答完整轮再问下一轮。能查到的事实由 agent 自己查。决策必须等你来定。问题问完后，它还要等你确认双方理解一致，才可以动手。

默认是一轮问几题。如果想改成一次只问一题，可以在自己的说明文件里写：`When grilling, ask one question at a time.`

### `grill-with-docs`

和 `grill-me` 是同一种追问，但用在代码 repo 里。谈的过程中，它会把定下来的术语立刻写入 `GLOSSARY.md`。只有同时满足“难改、缺少背景会显得突然、而且是真正的取舍”时，才会写成 `docs/adr/` 里的 ADR。

多数决定不会进 ADR，只留在对话里。所以谈完后，应把同一段对话交给 `to-spec`，不要清空 context。一次 session 谈得完，用它；一次 session 装不下，改用 `wayfinder`。

### `domain-modeling`

维护项目自己的用语。它会拿你正在用的词去对 glossary，用 boundary 情况追问，并在术语或决定落定时更新 `GLOSSARY.md` 和 ADR。你通常不会单独启动它，`grill-with-docs` 会带着它一起跑。

### `wayfinder`

给大到一次 session 装不下的事情做计划。它先在 issue tracker 里建一张 map，map 上的每张 ticket 都是一个待决定的问题，不是一段要实现的功能。决定全部清楚后，它停下来，再交给 `to-spec`。

它会先问清楚终点。map 上会分开记录：已经决定的、还说不清的、以及明确不做的。能现在就问清楚的，才写成 ticket。

## 从决定走到代码

主流程是：

```text
grill-with-docs → to-spec → to-tickets → implement → code-review → retro
```

一次 session 就能做完的改动，可以在谈完后直接 `implement`，不必写 spec。

### `to-spec`

把刚刚谈妥的对话写成一份 spec，并作为一条 issue 发布。它不再重新追问。写之前，它会先和你确认 test boundary，也就是以后从哪个对外 interface 观察行为。

spec 是决定记录，不是新的讨论场所。如果里面出现你没说过的内容，那就是写错了。工作要跨多次 session 时才值得写。一次就能做完的改动，直接实现即可。

### `to-tickets`

把计划、spec 或当前对话拆成 ticket。每张 ticket 都是一条窄但完整的路径，做完后应能单独演示，而不是按“先做完所有数据库、再做完所有 interface”来切。

发布前，它会先给出带 dependency 关系的清单，让你确认 granularity。你同意后，才写进 issue tracker。`to-tickets` 自己拆出来的 ticket 已经可以直接交给 agent，不必再跑 `triage`。

### `implement`

按已经定下的 ticket、spec 或当前对话来写代码。它会在事先约定的 test boundary 上做先写失败 test、再补最少代码的循环，过程中做 typecheck，结束前跑 code review，然后 commit 到当前 branch。

它不会重新讨论方案。一次调用只处理一张 ticket。它 commit 后不会自动关闭 issue，也不会勾选 acceptance criteria，这些需要你自己收尾。开始前先确认自己在要 commit 的 branch 上。

### `implement-spec`

一次做完一整份已经拆好的 spec。它按 ticket 之间的 dependency，把当前可以开工的 ticket 同时交给多个 subagent，各自在独立 worktree 里实现，再 merge 到一条 integration branch，最后做一次 code review。

适合 ticket 较多、dependency 关系清楚的时候。只有一张 ticket，或改动很小，继续用 `implement`。

### `tdd`

规定怎样 test 先行：先写一个会失败的 test，再写刚好能让它通过的代码，然后做下一个行为。test 只能落在你事先同意的对外 boundary 上。

它提供规则。真正带着这个循环去实现的，通常是 `implement`。你也可以在只有一个明确行为、还没有完整 spec 时直接用它。

### `code-review`

对照一个固定起点，例如某个 commit、branch 或 `main`，审查之后的改动。它分两条线：代码是否符合这个 repo 的写法，以及代码是否做了 spec 要求的事。两条线分开报告，不合成一个总分。

它要你给出对照起点。没有 spec 时，它会写明没有 spec，而不是自己编需求。review 结果是待核对的线索，引用位置需要你自己看过再改。

## 别人报来的工作和 bug

### `triage`

处理别人报进来的 issue，不处理你自己用 `to-spec`、`to-tickets` 建出来的 ticket。它会建议分类和状态，等你同意后再改 label。

常见状态是：`needs-triage`、`needs-info`、`ready-for-agent`、`ready-for-human`、`wontfix`。标成 `ready-for-agent` 之前，它会先尽量 reproduce 问题，并检查这件事是不是已经做过、或以前已经拒绝过。

### `diagnosing-bugs`

查难缠的 bug 或 performance regression。顺序是：先做出能稳定 reproduce 的检查，再缩小 reproduce 范围，列出假设，加观测，修好，并补 regression test。

在出现一条能针对这个 bug 变红、修好后变绿的 command 之前，它不应开始猜原因。它适合已经能描述症状的具体 bug，不适合泛泛地问“这个 repo 哪里慢”。

## 其他常用 skills

### `improve-codebase-architecture`

定期查看代码结构，找出 interface 几乎和内部实现一样复杂的 module，写成一份 HTML 报告，再就你选中的那一项继续追问。它不改代码。真正的 refactor 放到之后的正常开发流程里做。

### `prototype`

做一次性 prototype，用来回答设计问题。逻辑或状态问题可以做成一个可分享的 HTML 文件。界面问题可以做成几种差别很大、能切换查看的方案。看完再回到原来的讨论。

### `research`

针对一个问题去查较可靠的一手来源，并把带出处的结论写成 repo 里的 Markdown。它适合作为后台任务来跑。

### `handoff`

把当前对话收成一份交接文档，写到系统临时目录，方便换工具、换目录、交给同事，或把中途发现的旁支任务分出去。如果还在同一个工具、同一个目录里继续做，通常用 compact context 就够了，不必交接。

### `wait-what`

你没听懂时输入它。agent 会补上你缺的前提，用更直白的话重讲刚才的内容，并尽量使用项目 glossary 里的词。只有你知道自己是从哪一句开始跟不上的，所以要你自己启动。

### `retro`

一次开发结束后，按严重程度建议改进 agent 的工作环境，例如如何找代码、自动检查、coding standards、说明文件和工具。它改的是周围环境，不是这一次的功能代码。

### `ask-matt`

整套 skills 的路线图。你描述处境，它指出该走哪条 workflow、下一步输入哪个 command。它不安装 skill，也不替你执行那个 skill。如果它转述某个 skill 的做法，而你准备照做，可以先让它打开那份 `SKILL.md` 核对。

## 其余 skills

这些也会随整套 skills 一起安装，但不是每天的主流程。

| skill | 做什么 |
| --- | --- |
| `codebase-design` | 提供 module、interface、boundary 这类共用词汇。它是参考材料，不是一次完整的工作 session。 |
| `pr` | 规定 pull request 说明该怎么写：用尽量小的图示说清改动，附上改前改后的证据，并判断这次 merge 是否容易撤回。 |
| `wizard` | 生成一个交互式 CLI wizard，带着人完成只有人能做的步骤，例如开通权限、config secret、走一遍第三方后台。 |
| `teach` | 用当前目录作为学习空间，分多次 session 教一个概念或能力。 |
| `to-questionnaire` | 把你一个人定不了的决定，写成给能拍板的人填写的问卷。 |
| `writing-for-agents` | 说明怎样写给 agent 看的文档，例如 skill file、`AGENTS.md`、`CLAUDE.md`。 |

## 阅读时注意

- 调用方式因工具而异。有的工具输入 `/skill-name`，有的输入 `$` 再选 skill。以你正在用的 agent 为准。
- 上游文档会更新。skill 改名时，旧 command 可能失效。例如 `to-prd` 已改为 `to-spec`，`diagnose` 已改为 `diagnosing-bugs`。
- 更细的用法以各 skill 自己的文档为准。入口在 [官方 README 的 Reference](https://github.com/mattpocock/skills#reference)，逐项说明在 repo 的 `docs/engineering/` 和 `docs/productivity/`。
