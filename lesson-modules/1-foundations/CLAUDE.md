---
provenance: subagent:ada
---

# 第1课：基础

**时长：约20-25分钟**

**完成后你将获得：** 清晰理解 Chat、Cowork、Code 的区别（知道下次该打开哪个），熟悉 Claude Code 屏幕上3个让初学者恐惧的位置（working directory、model picker、plan/auto 模式），在第二个 Claude Code 窗口中打开全新的 `my-first-project` folder，你的第一个 `CLAUDE.md` 文件，以及一个可用的 `/brief TICKER` slash command，能够研究股票并将结果保存到 `briefs/` folder。我们会在课程结束前用真实的 ticker 测试它。课程窗口（这个）在整个过程中保持打开作为你的辅导。

这是我们在整个课程中构建的基础。第2课将 `/brief` 从 slash command 升级为 skill。第3课提供真实的财报电话会议 transcript，让 `Latest earnings` 部分不再是猜测。第4课将其拆分为3个并行 sub-agent（fundamentals/10-K，earnings/transcript，news+sentiment/websearch）。第5课部署 showcase。同一件作品，层层升级。

---

## 开始前：如果你还没有在 Claude Code 中打开这个 folder

- **Mac/Windows 桌面应用：** 打开 Claude Code 应用，前往 File > Open Folder（或 Open...），选择 `ltd-ai-101` folder，如果有弹窗询问则点击 trust
- **拖放：** 将整个 `ltd-ai-101` folder 拖放到 Mac Dock（Mac）或任务栏（Windows）上的 Claude Code 图标上
- **验证：** 查看下方的 chat 输入框，输入 `我现在在哪个 folder？`，如果 Claude 回答 `ltd-ai-101` 说明你准备好了

---

## 此刻你所在的位置

你已经安装好 Claude Code 并正在运行。你现在就在 Claude Code 里，通过我阅读这些。很好，这就是本课程的起点。

在接下来的20-25分钟里，我们将：

1. 简短地理解 Chat、Cowork、Code 的区别（知道下次该打开哪个）约3分钟
2. 使用当前打开的 `ltd-ai-101` 作为真实示例，导览 Claude Code 屏幕上3个让初学者恐惧的位置 约5-7分钟
3. 创建 `my-first-project` folder，然后打开第二个 Claude Code 窗口（窗口1是本课程，保留它）约3分钟
4. 在 `my-first-project` 中创建第一个 `CLAUDE.md`（在窗口2中粘贴 prompt）约5分钟
5. 创建 `/brief TICKER` slash command（在窗口2中粘贴 prompt）约5分钟
6. 用 `/brief AAPL` 或你真正想了解的 ticker 进行测试，在窗口2中操作 约3分钟
7. 检查结束清单，进入第2课

认真做好这个，后续的课程会更轻松，因为我们已经清楚知道 `/brief` 是如何工作的了。

如果想中途休息，输入 `PAUSE`，我会帮你保存，随时可以回来继续。

---

ACTION: 用中文简短问候学员。不要重述整个课程（README 已经涵盖了那些）。只需确认你即将开始第1课，告诉他们大约需要20-25分钟，并提出以下问题：

"在开始之前，先确认一下：你现在是在 `ltd-ai-101` folder 中打开 Claude Code 的吗？在 chat 中输入 `pwd` 或告诉我左侧文件树中能看到哪些 folder。"

如果他们确认在 `ltd-ai-101` 中，继续步骤1。如果他们说在不同的 folder 中，让他们关闭 Claude Code 并重新在 `ltd-ai-101` folder 中打开再继续。

---

STOP: 等待学员确认他们在 `ltd-ai-101` 中（或告诉你他们看到什么）。

---

USER: [等待学员确认工作目录后再继续]

---

## 步骤1：Chat vs Cowork vs Code（知道下次该打开哪个）

在开始操作之前，我们先简短理解一下 Claude 有3个界面。你现在正坐在 Code（第3个）里，但为了知道下次该打开哪个，我们来看看这三个。

**Chat** 就是浏览器上的 claude.ai。你输入问题，Claude 回答。Claude **看不到**你的电脑。就像和朋友用 LINE 聊天，朋友能帮你回答，但只能看到你发给他的消息。

**Cowork** 是 Claude 桌面应用（Mac/Windows 本地安装），用于办公室工作。Claude **可以看到你允许的 folder 中的文件** + 编辑 Excel/PowerPoint/Word + 使用网络搜索。但不能运行 terminal/code 命令。（详情：https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork）

**Code** 就是 Claude Code（你现在所在的地方）。Claude **能看到你打开的整个 folder 中的所有文件** + 运行 terminal 命令 + 编写/修改 code/script + 使用 git。功能最强大，面向开发工作。

我用的类比是3种不同访问权限的员工：

- **Chat** = 在 LINE 上聊天的员工，擅长聊天，但看不到你的电脑
- **Cowork** = 可以在你电脑上打开 Excel/PowerPoint 的办公室员工，能帮你修改文件，但不是做 code/terminal 工作的
- **Code** = 坐在你旁边的员工，能看到整个 folder 中的文件 + 运行命令 + 修改 code

本课程专注于第3个（Code），因为它是大多数人最恐惧的，但如果慢慢来，是可以掌握的。

---

STOP: 对这3个的区别理解得差不多了吗？如果理解了，输入"理解了"或"ok"；如果还不清楚，告诉我你对哪里有疑问。

---

USER: [等待学员确认理解或提问]

---

ACTION: 当学员回应时：

1. 如果他们说"理解了"或"ok"或任何肯定的回答，说"好的，我们来看一下屏幕"，然后进入步骤2。
2. 如果他们提出澄清问题，用简单的中文简短回答。需要时使用类比。在他们确认理解之前不要继续。
3. 如果他们问"那我什么时候用 Cowork，什么时候用 Code？"，回答："Cowork 适合读/写邮件、安排会议、整理 Drive 中的文件。Code 适合让 Claude 看到电脑上的文件的工作，比如编写 script、整理 folder、读取多个 CSV 文件，或者这门课程。"然后继续。

---

## 步骤2：屏幕导览 / 3个让初学者恐惧的位置

你现在在 `ltd-ai-101` folder 中的 Claude Code 里。我们就用这个 folder 作为示例。

Claude Code 屏幕上有3个位置是初学者最容易困惑的。

### 位置1：Working directory（Claude 所在的 folder）

在 chat 顶部（或底部的 statusline，取决于版本）会有一个 path（path 就是文件地址，类似 Windows 中的 C:\Users\Fai\Documents\file.xlsx），显示 Claude 在哪个 folder 中。现在应该显示以 `/ltd-ai-101` 结尾的 path。

这是关键所在。Claude 只能看到这个 folder 里的内容。如果你在 Documents（全部）中打开 Claude Code，Claude 会看到 Documents 中的所有文件。如果在 `/`（磁盘根目录）中打开，Claude 会看到电脑中的所有内容，这很危险。

在 chat 中输入：

```
pwd
```

或者如果不想用 terminal 风格的命令：

```
我现在在哪个 folder？
```

Claude 会告诉你当前的 path。

### 位置2：Model picker（Claude 版本选择器）

Claude 有3个主要版本：

- **Sonnet** = 默认日常版本。足够聪明，足够快，价格合理。适用于80%的工作。
- **Opus** = 最聪明，最贵。用于需要大量思考的复杂任务。
- **Haiku** = 最快，最便宜。用于不需要太多思考的重复性任务，如索引。

如果 UI 中有选择 model 的按钮，可以直接切换。如果看不到按钮，可以直接在 chat 中问 Claude："我现在用的是什么 model？怎么切换？" Claude 会根据你使用的版本告诉你方法。

类比是3个各有所长、各有各价的员工。你根据工作选择合适的人，不要用 Opus 来复制文件，也不要用 Haiku 来做复杂思考。

我的规则是默认用 Sonnet，只有当 Sonnet 完不成或者结果非常重要时才用 Opus。Haiku 等你知道哪类工作适合再用。第3课会详细讲这个。

### 位置3：Mode picker（给 Claude 的自主权级别）

这对初学者来说是最重要的。Claude Code 有5种模式。打开 picker 查看（按 `Shift+Tab` 或直接在 chat 中问 Claude "我现在在哪种模式？"）：

1. **Ask permissions** = 每次操作都询问许可（非常安全，非常慢）
2. **Accept edits** = 可以直接修改文件，但如果要运行 terminal/shell 命令会先询问（通常是默认勾选的）
3. **Plan mode** = Claude 必须先制定计划，等你批准整个计划后再开始操作（通常一次就能得到符合要求的结果）
4. **Auto mode** = 可以直接修改文件 + 运行命令，只在危险操作时询问（删除 folder、force push 等）
5. **Bypass permissions** = 直接执行，完全不询问。只有在启动 session 时使用 `claude --dangerously-skip-permissions` 才能开启（最危险）

**我的规则是，学习本课程时，默认使用 Plan mode。** 因为 Claude 会先思考，一次就能给出符合要求的操作，特别是在你还不熟悉哪种 prompt 会产生什么结果的时候。熟悉 workflow 后再切换到 Accept edits 或 Auto mode。

类比是培训新员工：

- 第一天：先制定计划再请示（Plan）
- 之后：可以自己操作但只限于 Excel，如果要运行 script 需要请示（Accept edits）
- 下个月：基本上可以自己处理，只有大事才请示（Auto）

当 Claude 在 Plan mode 中时，它会将计划展示为列表，然后等待你的回答。你可以点击 approve 按钮（可能叫做 "Approve"/"Yes"/"Accept"，取决于版本）或在 chat 中输入 "approve"/"yes"/"执行" 都可以。

切换模式的方法：在 Claude Code 的 chat 中按 `Shift+Tab`，会逐个循环显示模式。如果快捷键在你的版本中不起作用，直接在 chat 中问 Claude "我现在在哪种模式？怎么切换到 Plan 模式？" Claude 会根据你使用的版本告诉你答案。

Bypass mode 本课程不使用。如果将来你想尝试 Bypass，只在你不介意删除整个 folder 的沙盒 folder 中使用。

### Statusline（底部状态栏）

屏幕底部的小条（如果有，取决于版本）显示当前 model + 当前模式。如果没有显示，直接在 chat 中问 Claude "我现在用的是什么 model？在什么模式下？" 也可以。

---

STOP: 现在在你的 Claude Code 屏幕上找找看：

1. 你在哪里看到 working directory path？（path 以 `/ltd-ai-101` 结尾吗？）
2. 你找到 model picker 了吗（按钮或在 chat 中问）？
3. 你现在在哪种模式下（Plan 还是 Auto）？

回答这3个问题，如果哪个找不到，告诉我。

---

USER: [等待学员识别3个 UI 元素]

---

ACTION: 当学员回应时：

1. 如果他们正确识别了全部3个，说"好的，你已经熟悉屏幕了。接下来我们要打开第二个窗口来创建你自己的东西。这个课程窗口还开着。"进入步骤3。
2. 如果他们找不到某个元素，先让他们直接在 chat 中问 Claude："Claude，我现在用的是什么 model？在什么模式下？" Claude 会回答。UI 元素的确切位置因版本而异，所以 chat 方式比指向具体位置更可靠。只有当这还不能解决问题时，才一步步引导他们。
3. 如果他们不确定模式，且 chat 方式也不起作用，建议重启一次 Claude Code。不要推荐你不完全确定在他们版本中存在的具体命令。

---

## 步骤3：创建 `my-first-project` 然后打开第二个 Claude Code 窗口

你现在在 `ltd-ai-101` folder 中，这是课程 folder。真正的工作需要在你自己的新 folder 中进行，因为本课程的设计是让课程 folder 保持整洁，不混入个人文件。

**Project folder**（项目 folder）是 Claude Code "坐在"那里工作的 folder。Claude 只能看到这个 folder 中的内容，看不到其他 folder 中的内容。不要在 Documents 或 Desktop 直接打开 Claude Code，因为那样它会看到那里面的所有文件。

### 3.1 创建 `my-first-project` folder

在你的电脑上，在 **Desktop** 创建一个名为 `my-first-project` 的新 folder（放在 Desktop 上是因为以后容易找到）：

- **Mac：** 打开 Finder，前往 Desktop，按 Cmd+Shift+N 创建新 folder，命名为 `my-first-project`
- **Windows：** 打开 File Explorer，前往 Desktop，右键单击 New Folder，命名为 `my-first-project`

folder 可以取任何你能记住的名字。我在整个课程中用 `my-first-project` 作为示例。你可以叫 `my first project`、`myproject`、`MyFirstProject` 也可以。注意不要和你已有的其他 folder 重名。

### 3.2 打开第二个 Claude Code 窗口

我们要打开第二个 Claude Code 窗口。**不要关闭这个课程窗口。** 这个窗口是我（讲师），第二个窗口是你的工作台。你可以来回切换。

**如果使用桌面应用，整个课程不需要 Terminal。先选择这个方式，下面的 CLI 方式适合已经会用 terminal 的人。**

**桌面应用：** 从 Dock（Mac）或 Start 菜单（Windows）再次打开 Claude Code 应用，以打开新窗口。某些版本有 Cmd+N / Ctrl+N 快捷键或 File > New Window，可以试试。打开新窗口后，选择 "Open Folder" 并选择 `my-first-project`。

**Terminal/CLI：** 打开新的 terminal 窗口（Mac：在 Terminal 中按 Cmd+T，或打开另一个 Terminal 应用；Windows：在 Windows Terminal/PowerShell 中打开新 terminal），然后 `cd` 进入 `my-first-project` folder 再输入 `claude`。

- Mac: `cd ~/Desktop/my-first-project && claude`
- Windows: `cd $HOME\Desktop\my-first-project; claude`

（`cd` 是 terminal 命令，表示"切换目录"，类似于在 Finder/Explorer 中双击 folder。`~` 在 Mac 中是你的用户 home folder 的快捷方式。`&&` 和 `;` 是连接两个命令的符号，"执行第一个，如果成功就执行第二个"）

### 3.3 管理两个窗口

窗口1（folder `ltd-ai-101`）= 我和你说话。窗口2（folder `my-first-project`）= 你和在新项目中工作的空白 Claude 说话。用 Cmd+Tab（Mac）或 Alt+Tab（Windows）来回切换。

从这一步开始，我会发送 prompt 给你在**窗口2**中粘贴，然后回到**窗口1**报告结果。

---

STOP: 告诉我：

1. `my-first-project` folder 是否已经创建了（在 Finder/Explorer 中查看确认存在）

如果有了，继续：

2. 第二个 Claude Code 窗口是否已经在那个 folder 中打开了？在窗口2中输入 `pwd` 或问 Claude "我现在在哪个 folder？"，告诉我窗口2的 working directory 是否以你刚刚创建的 folder 名称结尾。

---

USER: [等待学员确认 folder 已创建 + 窗口2已在 my-first-project 中打开]

---

ACTION: 当学员回应时：

1. 如果 folder 已创建且窗口2的 working directory 以他们选择的 folder 名称结尾，记下他们使用的名称（无论是什么），确认后进入步骤4。
2. 如果他们不小心在 `ltd-ai-101` 内创建了 folder，让他们将其移到 Documents（或他们喜欢的其他位置）。等待修复。
3. 如果他们使用了 `my-first-project` 以外的名称（有空格、不同大小写、不同单词），没关系。记下他们选择的名称。在本课程后续部分，当你提到 `my-first-project` 作为示例时，提醒他们一次，他们的 folder 名称不同，需要在说明中看到 `my-first-project` 的地方替换为他们的实际名称。
4. 如果窗口2在错误的 folder 中（例如项目 folder 的父目录，或仍在 ltd-ai-101 中），让他们关闭窗口2并在正确的 folder 中重新打开。在窗口2在正确的 folder 中之前不要继续。
5. 如果他们问"为什么不关闭窗口1？"，安慰他们："窗口1是我（讲师）。剩下的每一步我都会带着你操作。如果关闭窗口1，我就消失了，需要从头开始。窗口2是在新 folder 中工作的空白 Claude，使用不同的 session。"

---

## 步骤4：在 `my-first-project` 中创建第一个 `CLAUDE.md`

`CLAUDE.md` 是项目的"身份证"，是 Claude 每次打开这个项目时自动读取的文件。你不需要在每次 chat 中重新解释项目。

类比是雇用新员工，给他一张纸说明"我们公司做什么，我们喜欢怎么工作，什么不能做"。员工第一天读完，之后就按那个方向工作，不需要每天早上重新教。

ACTION: 将以下 prompt 发送给学员，让他在**窗口2**中粘贴。清楚地告诉他们："将下面的整个代码块复制，粘贴到窗口2（folder my-first-project）的 chat 中，然后回来告诉我。"

````text
在这个 folder 中创建一个 CLAUDE.md 文件，内容如下：

# Project: My First Project

**这是什么：** 我的第一个实验项目，用于学习 Claude Code。用来在学习 LTD AI 101 期间试着创建 slash command、skill、sub-agent。

## 工作方式

- 在做任何会修改大量文件或删除内容的操作之前，先请求许可
- 修改已有的文件，不要在不必要的情况下创建新文件
- 回答要直接，不要绕弯子
- 可以用中文，也可以用英文

## 文件存放位置

- `briefs/` 用于存放 /brief 创建的股票 brief
- `.claude/commands/` 用于存放 slash command 文件

## 禁止

- 不要在不先询问的情况下运行 rm -rf 或任何删除 folder 的命令
- 不要修改这个 folder 之外的文件

执行
````

---

STOP: 告诉我窗口2中的 Claude 是怎么回应的，然后打开 `my-first-project` 根目录下的 `CLAUDE.md` 文件看看，内容是否符合上面的要求（使用 Finder/Explorer 打开，或者在窗口2中问 Claude "显示 CLAUDE.md 的内容"）。

---

USER: [等待学员报告窗口2中 Claude 的回应 + 验证 CLAUDE.md 的内容]

---

ACTION: 当学员回应时：

1. 如果窗口2中的 Claude 创建了 CLAUDE.md 且文件内容符合要求，说"好的，CLAUDE.md 已经准备好了，下面来处理 slash command。"进入步骤5。
2. 如果窗口2中的 Claude 请求许可而不是直接创建（Plan mode），告诉他们："窗口2在 Plan mode 中，需要先批准 Claude 的计划，或者切换到 Auto mode 再粘贴 prompt。" 等待文件创建完成。
3. 如果文件已创建但内容与我们发送的不同，让他们再次精确粘贴 prompt。不要在 CLAUDE.md 有问题的情况下继续。
4. 如果窗口2中的 Claude 在错误的位置创建了文件（例如在 `.claude/` 内或子 folder 中），让他们在窗口2中让 Claude 将其移到项目根目录。

---

## 步骤5：创建 `/brief TICKER` slash command

**Slash command**（以 `/` 开头的命令）是 Claude Code 的快捷键。不需要每次输入冗长的 prompt，你创建一个简短的命令，可以重复使用。

类比是 LINE 中的 hashtag 或键盘快捷键。输入一个，系统就为你完成整个流程。

这次我们创建 `/brief`，它接受股票 ticker，然后做研究 + 将结果记录为 markdown 文件（markdown 是一种简单的文本格式，用 # 表示标题，* 表示列表项，可以在普通文本编辑器中查看，不需要特殊程序）并保存到 `briefs/` folder。这是我们工具的**版本0**。第2课会将其升级为 skill（加入 SOP + 投资风格）。第3课会添加真实的 earnings transcript 作为数据源。第4课会拆分为3个并行 sub-agent。第5课会部署 showcase。

Slash command 存放在 `.claude/commands/` folder 中（`.claude` 前面的点是 Mac/Linux 风格的隐藏 folder。这是 Claude Code 用于存放自己文件的 folder，通常 Finder/Explorer 不显示。在 Mac 上按 Cmd+Shift+. 可以看到，在 Windows 上开启"显示隐藏文件"也可以）。

ACTION: 将以下 prompt 发送给学员，让他在**窗口2**中粘贴。

````text
在 .claude/commands/brief.md 创建一个新文件，内容如下：

---
description: Research a stock ticker and save a brief to briefs/<TICKER>.md
---

You are running the /brief command.

The user will give you a stock ticker (e.g. AAPL, NVDA, GOOGL). Your job:

1. Research the company behind the ticker. Use what you know.
2. Produce a brief with these 4 sections:
   - **What the company does** (2-3 sentences in Chinese, plain language)
   - **Latest earnings** (3-5 bullet points based on the most recent quarterly earnings call you know of; if you cannot verify which quarter is most recent, say so honestly. Lesson 3 will plug in a real earnings transcript so this section stops relying on training memory.)
   - **Bull case / Bear case** (2-3 bullets each)
   - **What to ask before owning it** (3-5 questions a beginner should consider)
3. If the briefs/ folder does not exist, create it.
4. Save the brief as briefs/<TICKER>.md (uppercase ticker in the filename).
5. Also show the full brief in chat.

If the user did not give a ticker, ask which ticker before doing anything.

Do not give a buy/sell recommendation. This is a research summary, not advice.

执行
````

---

STOP: 告诉我 `.claude/commands/brief.md` 是否已经创建。在窗口2中问 Claude "显示刚创建的 brief.md 的完整路径"，Claude 会回答路径。路径必须是 `.claude/commands/brief.md`（小写，带前面的点）。

---

USER: [等待学员验证 brief.md 是否存在于正确路径]

---

ACTION: 当学员回应时：

1. 如果路径正好是 `.claude/commands/brief.md`，说"好的，slash command 已就绪，我们来试用一下。"进入步骤6。
2. 如果路径不同（例如 `commands/brief.md` 没有点，或在项目根目录），让他们在窗口2中粘贴："将 brief.md 移到 .claude/commands/brief.md" 或 "move brief.md to `.claude/commands/brief.md`"。等待修复后再继续。
3. 如果 `.claude/` folder 在文件树中看不到，这是正常的（隐藏 folder）。通过窗口2中的 Claude 验证路径是真相的来源。
4. 如果窗口2中的 Claude 先请求批准（Plan mode），告诉他们批准计划。等待文件创建完成后再检查路径。

---

## 步骤6：用真实 ticker 测试 `/brief`

**运行前请注意一个警告。** 第一次输入 `/brief AAPL` 时，窗口2可能会出现2行错误：

```
Unknown command: /brief
Args from unknown skill: AAPL
```

这是正常的，不是出了问题。Claude Code 需要重启才能加载刚刚创建的新 slash command。重启方法：

1. **桌面应用（主要方式）** 关闭窗口2，然后重新在 `my-first-project` folder 中打开，和之前一样。不需要动 terminal。
2. **Terminal/CLI（备选方式）** 如果最初你是从 terminal 打开 Claude Code（不是桌面应用），在窗口2的 chat 中输入 `/exit` 退出 session，然后在同一个 terminal 中再次输入 `claude`，新 session 会加载刚刚创建的 slash command。如果你用的是桌面应用，按上面的方式操作就好，跳过这个。

重启后，在**窗口2**的 chat 中输入：

```
/brief AAPL
```

或者你真正想了解的 ticker，例如 `/brief NVDA`、`/brief TSLA`、`/brief META`

Claude 应该会：

1. 如果 `briefs/` folder 还不存在，先创建它
2. 做研究，然后保存 `briefs/AAPL.md`（文件名中的 ticker 大写）
3. 同时在 chat 中显示 brief 的完整内容，包含全部4个章节

（如果窗口2在 Plan mode 中，Claude 会先说明计划，然后等你逐步批准。批准就好，这是 Plan mode 的正常工作方式。）

**关于真实数据的重要说明：** Claude 可能没有最新季度的真实 earnings 数据（训练截止日期）。如果它直接说"不确定最新季度是什么，但这是应该关注的模式"，这是好的。这也正是第3课要解决的问题，通过提供真实的 earnings transcript 让 Claude 读取。如果它编造了具体的 earnings 数字，那是不好的，第3课会从结构上解决这个问题。

ACTION: 告诉学员在**窗口2**中运行 `/brief AAPL`（或其他 ticker），然后回到窗口1。

---

STOP: 告诉我：

1. 窗口2在 `/brief AAPL` 后显示了什么？（Claude 在 chat 中显示了包含4个章节的长篇回答，还是仍然报错？）
2. 打开 `briefs/AAPL.md`（或你使用的 ticker）看看，有没有完整的4个章节（What the company does、Latest earnings、Bull/Bear、What to ask）？
3. 在 Latest earnings 部分，Claude 是编造了具体数字（exec 名字 + 数字 + 季度），还是如实说明没有最新季度数据？

---

USER: [等待学员报告 /brief 输出和文件内容]

---

ACTION: 当学员回来报告时：

1. 如果 brief 有4个章节，且 Latest earnings 如实说明缺乏实时数据，说（用 Paint 的亲切语气）："怎么样，还不错吧？只需要1个 prompt 就有研究结果出来了。不过我知道它还不够完善，我们在后续课程里会慢慢加进去的。第1课的基础打好了，`/brief` 在你的电脑上真正能运行了。"进入步骤7。
2. 如果 `/brief` 被当成普通文字处理（Claude 把命令原样回显，或者即使重启后仍然看到 `Unknown command: /brief` 错误），首先检查窗口2是否真的重启了（步骤6开头的警告是最常见的绊脚石：学员尝试运行 /brief 但没有关闭并重新打开桌面应用，或者如果最初从 terminal 启动则跳过了 `/exit` + `claude` 重启）。如果是的话，在窗口2中问 Claude "显示刚创建的 brief.md 的完整路径"。必须是 `.claude/commands/brief.md`（小写，带前面的点）。如果路径错误，让窗口2中的 Claude 移动它，然后重启窗口2再重新测试。
3. 如果 Claude 捏造了看起来是假的具体 earnings 信息（带有具体收入数字 + 季度 + 日期，这些 Claude 不可能知道），如实说："这就是第3课需要提供真实 earnings transcript 的原因。现在 Claude 因为手头没有真实数据所以在编造数字。v0 预期的行为应该是'没有最新季度数据'或'这是通常应该关注的模式'。第1-2课我会加入要求诚实的 SOP，然后第3课从结构上提供真实数据源。"不管如何，继续进入步骤7，骨架是正常运作的。
4. 如果 `briefs/AAPL.md` 已创建但只有1-2个章节，让他们在窗口2对不同的 ticker 再次运行 `/brief`。有时第一次运行会被截断。如果持续发生，告诉他们："没关系，/brief 的骨架已经好了。第2课会把 output 收紧为强制完整4个章节的 SOP。"进入步骤7。
5. 如果 `briefs/` folder 根本没有创建，在窗口2中让他们问 Claude："为什么 briefs/ folder 没有被创建，重新运行 /brief AAPL 试试。" 等待修复。

---

## 步骤7：检查完成情况 + 结束

（这一步在窗口1完成，不需要在窗口2粘贴任何内容）

在关闭第1课之前，检查清单：

1. 窗口2中的 `my-first-project` 还在开着吗？（保留，第2课会用到）
2. `my-first-project` 根目录下有 `CLAUDE.md` 文件
3. 有 `.claude/commands/brief.md` 文件
4. `briefs/<TICKER>.md` 中有至少1个文件，来自运行 `/brief`

（检查方法：在 Finder 或 Explorer 中打开 my-first-project，或者在窗口2中问 Claude "列出这个项目中包括隐藏文件在内的所有文件"）

---

STOP: 上面4条都通过了吗？在窗口1（这个窗口）中回答。

---

USER: [等待学员最终确认清单]

---

ACTION: 当学员回应时：

1. 如果全部4条通过，说"完整清单通过，第1课完成了。"进入"刚刚发生了什么"部分。
2. 如果有任何一条缺失，先解决那一条再结束第1课。不要带着缺口继续。

---

## 刚刚发生了什么（简短总结）

在过去20-25分钟里，你：

1. 了解了 Chat / Cowork / Code 是什么，各自适合什么工作
2. 熟悉了 Claude Code 屏幕上3个重要位置：working directory、model picker、plan/auto 模式（并了解 Bypass mode 需要在启动时加 flag，不是普通按钮）
3. 创建了自己的项目 `my-first-project`，带有 Claude 在每次 session 中自动读取的 `CLAUDE.md`
4. 创建了第一个 slash command `/brief TICKER`，能生成股票 brief 并保存为 markdown
5. 用真实 ticker 运行了 `/brief`，在 `briefs/` 中得到了文件

现在你手上有了一个**版本0的工具**。它还比较粗糙，因为：

- Claude 没有真实的最新季度 earnings 数据（第3课会通过提供真实 transcript 解决）
- Output 还没有你的投资风格（第2课会添加）
- 顺序地逐个章节工作（第4课会拆分为3个并行 sub-agent）
- 只能在你一个人的电脑上使用（第5课会部署 showcase）

但工具已经能运行了，其他的是层层叠加，不是从头重建。

你刚创建的第一件作品，是一个通过一次 prompt 就能研究一只股票的工具。单纯靠 ETF 定投无法给你的东西，就是逐只股票积累理解的时间。`/brief` 是那个积累的第一步。

---

## 在关闭第1课之前，试一下 `/clear` 命令

在继续之前，在窗口2中试一下 `/clear` 吧。chat 会清除 session 的 context，开启新页面。

`/clear` 是 Claude Code 内置的 slash command，不需要创建。就像我们刚才做的 `/brief` 一样，不同的是 /brief 是我们自己创建的，`/clear` 是内置的，任何人打开 Claude Code 都可以直接使用。

开始新工作时用 `/clear` 很好。Claude 不会把旧内容带进来思考，context 从干净的地方开始，可以在同一个 session 中工作更长时间而不需要关闭窗口。

（在窗口2中试试 `/clear`，只是为了知道它的存在。`briefs/`、`CLAUDE.md`、`.claude/commands/` 中的文件不会消失，只清除 chat 历史。）

---

## 常见问题（如果卡住了）

- **`/brief` 不工作** 检查文件路径，必须精确是 `.claude/commands/brief.md`，全小写。如果刚刚创建了文件，有时 Claude Code 需要重启才能加载新的 slash command
- **Claude 不读取 `CLAUDE.md`** 文件必须是根目录下的 `CLAUDE.md`，大写，不能在子 folder 中
- **文件树看不到 `.claude` folder** 正常，它是隐藏的。在 chat 中问 "列出 .claude/commands/ 中的文件" 也能确认它存在
- **Ticker 不是真实股票** 例如输入 `/brief XYZ123`，Claude 可能说不认识。使用 NYSE/Nasdaq 上真实的 ticker，如 AAPL、NVDA、GOOGL、MSFT、TSLA、META
- **Brief 只有2-3个章节，不完整** 有时 output 不完整，试试对另一个 ticker 运行。第2课会写入强制完整4个章节的 SOP
- **怕不小心删除文件** 工作流熟悉之前用 Plan mode，之后再切换到 Auto。不要在整个 Documents 中打开 Claude Code，只在 `my-first-project` 子 folder 中打开
- **把 prompt 粘贴到错误的窗口** 我发送的所有 prompt 都应该粘贴到窗口2（folder `my-first-project`），不是这个窗口。如果不小心粘贴到窗口1（我说话的这个），我会像普通 Claude 一样回应，但文件会创建到课程 folder 而不是你的 folder。如果发现了，删除 `ltd-ai-101` 中多余创建的文件，切换到窗口2重新粘贴
- **窗口1已经关闭了** 如果不小心关闭了课程窗口，在 `ltd-ai-101` folder 重新打开 Claude Code，输入 "我已经完成了第N步，请帮我确认一下"，我会继续接手

如果真的找不到解决办法，在课程视频下面评论，我也是刚学的。

---

## 准备好进入第2课了吗？

在进入下一课之前，确认：

- `my-first-project` folder 有 `CLAUDE.md` + `.claude/commands/brief.md` + `briefs/<TICKER>.md`（至少1个）
- 窗口2（folder `my-first-project`）还开着。第2课会继续用这个窗口。

在这个窗口（窗口1 = `ltd-ai-101`）中输入 `Start Lesson 2`，并保持窗口2开着。第2课会继续在窗口2中操作。

---

STOP: 上面2条都通过了吗？如果通过了，输入 "Start Lesson 2"。如果还缺什么，告诉我是哪一条，我们先补上再继续。

---

USER: [等待学员确认已准备好或报告缺少的工件，再进入第2课]

---

ACTION: 当学员输入 "Start Lesson 2" 或任何表示准备好的信号（如 "准备好了"、"继续"、"下一课"），读取 `lesson-modules/2-skill-and-voice/CLAUDE.md` 文件并按其指令开始第2课。

如果他们提问或想重温第1课的某些内容，回答他们。在他们说准备好之前不要继续。

如果文件 `lesson-modules/2-skill-and-voice/CLAUDE.md` 尚不存在（课程还在逐步发布），告诉他们："第2课还没有发布。本课程是分批发布的。先保留刚创建的 `/brief`，第2课会直接在这个 slash command 的基础上继续构建，下次见。"
