---
provenance: subagent:ada
lesson: 3
title: Earnings transcript 作为数据源 + 控制 Token
---

# Lesson 3: Earnings transcript 作为数据源 + 控制 Token

**Time: ~25 min**

**You'll finish with:** `/brief TICKER` v2，其中 "Latest earnings" 部分读取你保存在本地的真实 earnings call transcript（不再从 Claude 停留在几个月前的 training cutoff 记忆中编造），以及 2 项控制成本的技能：了解本次 session 消耗了多少 % 的 context，以及根据任务选择合适的 model（Sonnet/Opus/Haiku）。新 brief 的 earnings 部分将可被核实，你也将开始看到这个工具在你手中是"省"还是"耗"。

Window 1（folder `ltd-ai-101`）还是我。Window 2（folder `my-first-project`）继续从 Lesson 2 保持打开，先别关。

如果想中途休息，输入 `PAUSE`，我会帮你保存，随时可以回来继续。

---

## What you're building today

Lesson 2 结束时 `/brief AAPL` v1 输出 6 个 section，加入了你的投资风格。还比较弱的地方是：**Section 3（Latest earnings）**。Claude 有 training cutoff（model 停止更新知识的日期）。你现在用的 model 大约了解到 2025 年底至 2026 年初（取决于你用的版本），此后发生的事情 Claude 并不真正知道。可能出现的 3 种情况：

1. **诚实情形** = Claude 直接告诉你"不确定最近这个季度的情况"
2. **糟糕情形** = Claude 根据概率编造具体数字（revenue + segment + guidance），而不是事实
3. **带 websearch 的 AI 情形** = 一些现代 Claude 可以自行调用 websearch，在网上查找后作答，但我们无法控制它会从哪个网站取数据，有时取到的是随机博客或不知名人士的 tweet，所以更好的方式是让我们自己提供选择好的 source，确保来源可靠

Lesson 3 在结构上修复了这个问题，让 skill 在写 Latest earnings 之前，先读取你放在项目 folder 里的 **earnings call transcript**。这份文件直接来自公司，不是别人解读后的新闻，skill 每次都会先读 transcript，再写 Latest earnings section。

此外我们还做另外 2 件事：

3. **`/context`**（或你用的 Claude Code 版本中显示 token 使用量的命令）查看这次 session 消耗了多少 % 的 context window
4. **Model picker discipline** 根据任务选择 Sonnet/Opus/Haiku

Lesson 3 结束后，你再次运行 `/brief AAPL`，"Latest earnings" section 将从你的 transcript 中提取真实数字，而不是从记忆中猜。

---

ACTION: 用中文简短问候学员。确认开始 Lesson 3（约 25 分钟）。然后问：

"在开始 Lesson 3 之前，先确认一下 Lesson 2 的成果。在窗口 2（folder `my-first-project`）里试着粘贴：

```
读取文件 .claude/skills/company-brief/SKILL.md，然后显示第一行，以及包含 'description' 的那一行
```

接着再粘贴：

```
读取项目根目录的 CLAUDE.md 文件，显示 'How I invest' 这个 section 的标题（如果有的话）
```

然后告诉我：窗口 2 的 Claude 是否能读取这两个文件，以及 'How I invest' section 是否还在 CLAUDE.md 里。"

---

STOP: 等待学员确认 Lesson 2 成果存在：
1. `.claude/skills/company-brief/SKILL.md` 可以读取（Claude 能显示第一行 + description）
2. `CLAUDE.md` 有 "How I invest" section（学员在 Lesson 2 自己写的）
3. 窗口 2 还开着，目录是 `my-first-project`

（如果有 Lesson 2 留下的 `briefs/AAPL.md` 也很好，等一下我们可以对比 v2 的变化）

---

USER: [Waits for student to confirm L2 artifacts + window 2 still open]

---

ACTION: When the student responds:

1. 如果两个文件都可以读取，"How I invest" section 还在，窗口 2 还开着，say "好，Lesson 2 的基础稳固，继续。" Move to Step 1.
2. 如果 SKILL.md 文件丢失，或窗口 2 的 Claude 无法读取，回答："skill 文件缺失，先回去补 Lesson 2 Step 2。如果想重新开始，在这个窗口输入 `Start Lesson 2`。" Wait for fix.
3. 如果 "How I invest" section 丢失（CLAUDE.md 被覆盖了），回答："投资风格 section 丢了，Lesson 3 会变弱，因为 skill 要调用那段内容。先回去补 Lesson 2 Step 3。" Wait for fix.
4. 如果学员改了 folder 名字（不是 `my-first-project`），记下实际使用的名字，之后每次提到 `my-first-project` 都替换成那个名字。
5. 如果窗口 2 已经关闭，让学员先重新打开项目 folder 的 Claude Code。

---

## Step 1: 为什么 /brief v1 的 Latest earnings 还比较弱

在粘贴任何东西之前，先理解问题。这不是技术细节，而是后面所有步骤存在的理由。

**Training cutoff** 是 Claude 停止更新知识的日期。每个 Claude 版本都只训练一次，然后知识就固定了。你现在用的版本了解的情况大概到 2025 年底至 2026 年初。**此后发生的一切 Claude 并不真正知道。**

想象一位 analyst，4 到 6 个月前读到了最后一份报纸，从那以后什么都没有读过。如果你问他最近一个季度的情况，会有 3 种结果：

- **诚实的 analyst：** "我不知道，我最新的信息停在 [某个日期]"
- **糟糕的 analyst：** 根据"应该会发生的"猜测，说得好像是真的，加上人名、日期、数字
- **使用 websearch 的 AI：** 有些现代 Claude 可以自行调用 websearch 在网上查找后作答，但我们无法控制它会从哪个网站取数据，有时取到的是随机博客或不认识的人发的 tweet，所以更好的方式是让我们自己提供选择好的 source，确保来源可靠

Claude 有时像好的 analyst，有时像糟糕的那种。我们可以在 SKILL.md 里写规则说"不要编造"，但规则在 SOP 里不是结构性修复，只是 instruction 层面的修复。结构性修复是：**让 Claude 在写那个 section 之前先读真实文件。**

**Lesson 3 的核心 pattern = "写 Latest earnings 之前先读 sources/ 里的 earnings transcript，如果没有 transcript 就直接说没有 source，不要编造"**

为什么用 earnings transcript 而不用新闻文章？因为 earnings transcript 是直接来自公司的文件，可以核实，在公司自己的 IR 页面上就能看到。新闻是别人写的。

---

STOP: 这个原理理解得差不多了吗？理解的话输入 "ok" 或 "明白"，有疑问随时说。

---

USER: [Waits for student to confirm understanding]

---

ACTION: When the student responds:

1. 如果理解了，say "好，去创建 `sources/` folder。" Move to Step 2.
2. 如果问"为什么不直接用 NotebookLM？"，回答："可以用。但在 Claude Code（你现在用的这个）里，直接连接对于刚开始的人来说还是有点复杂。paste-from-file = 概念相同，机制更轻量。Lesson 结束时我会展示一个 two-tab 的 workaround，用 NotebookLM web 作为多文件 source 的整理工具，如果你有兴趣的话。"
3. 如果问"我用的 Claude 版本 training cutoff 到底是什么时候？"，回答："直接在窗口 2 的 Claude 里问：'你现在用的 model 的 training cutoff 是什么时候？'Claude 自己知道答案。"（不要断言具体日期，保持模糊。）
4. 如果问"如果我放的 source 本身是错的，Claude 不也写错了吗？"，回答："对。external source 的质量就是你来把控的。SEC filing、公司 IR 页面的 earnings call transcript 是好的 source。不知名的 tweet、你不了解的人写的博客就不好。这一块的质量是你控制的。"

---

## Step 2: 创建 `sources/` folder + 放入第一个 source

这步分成 2 个子步骤：(a) 创建空 folder + (b) 放入真实的 earnings call transcript

Lesson 3 只用 **earnings call transcript** 作为 source，因为它容易获取，而且直接来自公司。Lesson 4 会为其他 sub-agent 添加别的 source（10-K）。

ACTION: 把这段 prompt 交给学员，让他们粘贴到**窗口 2** 里。说："复制这段内容，粘贴到窗口 2（folder `my-first-project`）的 chat 里，然后回来告诉我。"

````text
在项目根目录创建 sources/ folder（如果还没有的话）。这个 folder 里我会放 earnings call transcript，让 skill company-brief 在写 Latest earnings section 之前读取。按 ticker 建立子文件夹，例如 sources/AAPL/、sources/NVDA/。结构应该是：

sources/
  AAPL/
    （我会在下一步放 earnings transcript 到这里）
  README.md

在 sources/README.md 里简短写一句：'这个 folder 存放 earnings call transcript，供 skill company-brief 在写 Latest earnings section 之前读取。按 ticker 分子文件夹，放 .md 或 .txt 文件。'

立刻执行。
````

---

STOP: 告诉我：

1. 窗口 2 的 Claude 怎么回应的？（直接创建了，还是先征求 approve）
2. 让窗口 2 的 Claude 执行："列出 sources/ folder 里的所有文件"，应该至少看到 `sources/README.md` 这一个文件。

---

USER: [Waits for student to confirm sources/ folder + README.md created]

---

ACTION: When the student responds:

1. 如果 folder + README 都创建好了，say "好，结构准备好了，下一步放第一个 source。" Move to Step 2.5（放示例 source）.
2. **Plan mode 分支：** 如果窗口 2 的 Claude 先要求 approve，告诉学员："窗口 2 在 Plan mode。approve 计划，或者切换到 Auto mode 后重新粘贴，等创建完成后告诉我。" Wait until folder exists.
3. 如果 Claude 创建了 `sources/` 但没有 README，在窗口 2 粘贴："按照之前发给你的内容添加 `sources/README.md`。" Wait.
4. 如果 Claude 把 folder 建在了错误的位置（比如 `.claude/sources/` 或其他子文件夹里），粘贴："把 sources/ 移到项目根目录（和 briefs/、.claude/ 同级）。" Wait for fix.

---

## Step 2.5: 放入第一个 source（真实的 earnings transcript）

现在 folder 空的只有 README。这一步我们要放入**真实的 transcript**，是 Apple 的 earnings call。不是占位符，而是真实内容。你是投资者，你做的是真正的研究，所以 smoke test 也应该用真实数据，而不是假的。

**为什么不用占位符：** 如果用占位符测试，你只知道 skill 能读取 folder。如果用真实 transcript 测试，你同时知道：(a) skill 能读取 folder + (b) skill 能从长文本中提取真实数字 + (c) 你知道以后去哪里找 source。一次测试得到 3 个收益。

### 2.5.1 先创建空的 transcript 文件

先创建一个接收 transcript 的 md 文件，再去浏览器找真实 transcript 来粘贴。分成 2 步做，这样就不会搞混该粘贴什么。

ACTION: 把这段 prompt 交给学员，让他们粘贴到**窗口 2**：

````text
创建文件 sources/AAPL/q1-2026-call.md（如果你知道 Apple 最新发布的季度比这个新，比如 q2-2026-call.md，就用那个），内容如下：

---
ticker: AAPL
source_type: earnings_call_transcript
quarter: <你准备找的季度，例如 Q1 FY2026>
source_url: <找到 URL 后再填>
---

# Apple <quarter> Earnings Call (excerpt)

（transcript 将在下一步放入）

立刻执行。
````

---

STOP: 告诉我 Claude 创建了这个空文件了吗，路径是 `sources/AAPL/q1-2026-call.md`（或你选择的季度）。

---

USER: [Waits for student to confirm empty file created]

---

ACTION: When confirmed, move to 2.5.2.

### 2.5.2 从 Motley Fool 找真实 transcript

打开新的浏览器 tab，Google 搜索：

```
AAPL earnings call transcript site:motleyfool.com
```

或者 `site:fool.com` 也可以（Motley Fool 有 2 个 domain）。前几个结果通常是 Motley Fool 的文章，里面有完整的免费 transcript，不需要登录。

（如果 Motley Fool 没有你想要季度的 transcript，可以试 Apple IR 直接搜：`investor.apple.com` → Events → Recent earnings call，但大多数情况下 Motley Fool 都会覆盖。）

在打开的文章页面里：
1. 从地址栏复制 URL，保存好
2. 向下滚动找到 CEO 或 CFO 的开场词，比如 "Tim Cook: Thank you..." 或 "Kevan Parekh: Good afternoon..."
3. 复制 management discussion 部分（CEO/CFO 开场词）大约 **500-1500 个词**。这部分通常会分 segment（iPhone/Services/Mac/Wearables），有很多真实数字。

### 2.5.3 把 transcript 粘贴到刚创建的文件里

ACTION: 把这段 prompt 交给学员，让他们粘贴到**窗口 2**：

````text
打开刚创建的文件 sources/AAPL/q1-2026-call.md

1. 用我下面要提供的 Motley Fool URL 替换 frontmatter 里的 source_url
2. 用我下面要提供的 transcript 文字替换 '（transcript 将在下一步放入）' 这一行

source_url: <在这里粘贴 Motley Fool URL>

transcript:
<在这里粘贴 transcript 文字>

立刻执行，然后显示正文内容的前 2 行来验证。
````

（告诉学员把 `<在这里粘贴 URL...>` 和 `<在这里粘贴 transcript 文字...>` 替换成刚从浏览器复制来的实际内容，再把整块内容粘贴到窗口 2 的 chat 里。）

**备用方案（如果 10 分钟内找不到真实 transcript）：** 如果网络真的很差或流程卡住了，用占位符也行，但不要长期这样。替换用下面这段粘贴：

````text
打开刚创建的文件 sources/AAPL/q1-2026-call.md，用以下内容替换整个文件：

---
ticker: AAPL
source_type: placeholder
note: 真实内容还没放，用这个文件先测试 pipeline。真正使用前需要替换成真实 transcript。
---

# Placeholder source for AAPL

内容暂时为空。如果 skill 读取了这个文件然后按照指令写 Latest earnings，我就知道 skill 工作正常。下一步会替换成真实 transcript。

立刻执行。
````

---

STOP: 告诉我：

1. `sources/AAPL/<文件名>.md` 是否已更新，使用的文件名是什么
2. 放的是真实 transcript（来自 Motley Fool 或 Apple IR）还是备用占位符
3. 如果是真实 transcript：让窗口 2 的 Claude 验证 `show first 2 lines of body content`，第一行内容和你从浏览器复制的内容一致吗

---

USER: [Waits for student to confirm source file content (real transcript preferred, placeholder as fallback)]

---

ACTION: When the student responds:

1. 如果放了真实 transcript + 验证内容一致，say "好，第一个 source 是真实内容。运行 /brief 时，Latest earnings 就会从这个 transcript 里提取 bullet 点了。" Move to Step 3.
2. 如果用了占位符（备用方案），say "好，先用占位符测试 pipeline，但记得在用真实 output 之前替换成真实 transcript。skill 的质量取决于你提供的 source。" Move to Step 3.
3. **Plan mode 分支：** 如果 Claude 要求 approve，告诉学员："approve 计划，等创建完成。" Wait.
4. 如果学员用了 AAPL 以外的 ticker，没关系，记下那个 ticker，后面提到 AAPL 的地方都替换。
5. 如果学员卡在"Motley Fool 没有我想要季度的 transcript"：回答："可以试 Apple IR 直接搜：`investor.apple.com` → Investors → Events → Recent earnings call，通常有 webcast replay + transcript PDF 可以下载。"
6. 如果学员不清楚"management discussion section"是什么：回答："打开 transcript，向下滚动找 CEO 或 CFO 的开场词，比如 'Tim Cook: Thank you...' 或 'Kevan Parekh: Good afternoon...'，从那里开始复制 500-1500 个词就够了，不需要整个 call 的内容。"
7. 如果学员粘贴了很长的 transcript（超过 5000 个词），提醒："内容太长的话 pipeline 也能运行，但运行 /brief 时会消耗很多 token。剪到 1500 个词就够了。如果想保留完整内容，可以放在单独的 source 文件里。" Optional cleanup.

---

## Step 3: 修改 SKILL.md，让它读取 `sources/<TICKER>/`

现在 folder 和 source 文件都有了，但 skill 还不知道它们的存在。我们打开 `.claude/skills/company-brief/SKILL.md`，在写 Latest earnings 之前加一步"读取 sources/"。

**SKILL.md 需要改动的 2 处地方：**

1. **Steps section** 在当前写 Latest earnings 的步骤之前插入新步骤："写 Latest earnings section 之前，先读取 `sources/<TICKER>/` 里的所有文件"
2. **Section 3（Latest earnings）格式** 把规则从"使用已有知识"改成"先读 sources/<TICKER>/，如果为空就如实说没有 source，不要从记忆中编造"

ACTION: 把这段 prompt 交给学员，让他们粘贴到**窗口 2**：

````text
打开 .claude/skills/company-brief/SKILL.md，按以下方式修改：

1. 在 ## Steps section 里，在写 research 相关步骤之前插入新步骤：

   2. 读取 sources/<TICKER>/ 里的所有文件（如果 folder 存在）。如果没有 folder 或 folder 为空，在 Latest earnings section 直接说明 "sources/<TICKER>/ 里没有 earnings transcript"，不要从记忆中编造数字。

   然后对后面的步骤重新编号。

2. 在 ## Output format 下面的 ### 3. Latest earnings section 里，用以下内容替换原有内容：

### 3. Latest earnings
3-5 条 bullet。**Source：** 写这部分之前先读取 sources/<TICKER>/ 里的所有文件。如果 folder 为空或不存在，如实写："sources/<TICKER>/ 里没有 earnings transcript，跳过此 section 或请用户先放入 source。" 不要从记忆中编造数字。这里的每条 bullet 都必须能追溯到 sources/ 里的某个文件，并在 bullet 末尾注明来源文件，例如 (source: sources/AAPL/q1-2026-call.md)。

SKILL.md 的其他部分保持不变，不要删除其他 section，不要修改 frontmatter。

立刻执行，然后显示 ## Steps section 和 ### 3. Latest earnings section 现在的样子。
````

---

STOP: 告诉我：

1. 窗口 2 的 Claude 怎么回应的？（修改成功了吗）
2. 在 chat 里显示新的 step 列表 + 新的 "Latest earnings" section。检查 2 处：
   - 是否有新步骤说明在写 Latest earnings 之前先读 `sources/<TICKER>/`
   - "Latest earnings" section 是否强制要求追溯 `sources/` 里的文件
3. 其他 section（剩余的 Output format、Voice rules、When unsure）还完整吗

---

USER: [Waits for student to confirm SKILL.md edited correctly with steps + Latest earnings section updated]

---

ACTION: When the student responds:

1. 如果 3 项都通过，say "好，skill 现在知道有 sources/ 了。试着运行对比 v2 和 v1。" Move to Step 4.
2. **Plan mode 分支：** 如果 Claude 要求 approve，说："approve 计划。如果 Plan mode 提示将覆盖整个文件，先 reject，然后重新粘贴并说明'只修改 2 个 section，不要替换原有内容'。" Wait.
3. 如果 Claude **替换**了整个 SKILL.md（删掉了其他 section），粘贴："刚才操作错了，restore SKILL.md 的原有内容（Lesson 2 版本：6 个 section + Voice rules + When unsure），然后只修改 Steps section 和 Latest earnings section，其他部分不要动。" Wait.
4. 如果 Claude 修改了 Steps 但新步骤与旧步骤冲突（比如编号重复、缺少步骤），粘贴："显示完整的 Steps section，如果有重复步骤或缺失步骤，修复并按合理流程重新编号：确认 ticker → 读取 CLAUDE.md voice → 读取 sources/<TICKER>/ → 研究 → 保存 → 显示。" Wait.
5. 如果所有内容都正确，但学员说"我看不出跟之前有什么区别"（因为其他 section 很长，新步骤被淹没了），回答："正常。试试在窗口 2 问 Claude：'只显示 Steps section 和 Latest earnings section'，Claude 会帮你提取出来。" Wait for re-show.

---

## Step 4: 运行 /brief AAPL v2，与 v1 对比

目标：用肉眼看 v2（有 sources/）的 "Latest earnings" section 和 v1（Lesson 2）有什么不同。

**运行之前的预期：**

- 如果学员在 Step 2.5 放了真实 transcript，v2 的 Latest earnings 应该从那个 transcript 里提取 bullet，并在括号里注明来源文件，例如 `(source: sources/AAPL/q1-2026-call.md)`。
- 如果是占位符备用方案，v2 的 Latest earnings 应该如实说明"读到的 source 是占位符，没有真实的 earnings 数据"，不应该猜测。
- 如果 skill 仍然没有读 `sources/`（像之前一样编造数字），说明 Step 3 的修改没有生效，需要排查。

ACTION: 告诉学员按顺序做以下 3 件事：

0. 如果想保留 v1 的 brief 用来对比，在运行之前把 `briefs/AAPL.md` 复制到 `briefs/AAPL-v1.md`，因为 `/brief AAPL` 会覆盖原文件。

1. 在窗口 2 输入 `/brief AAPL`（或他在 sources/ 里用的 ticker）。
2. 等 Claude 完成，Plan mode → approve。
3. 打开 `briefs/AAPL.md`（会被 v1 覆盖），对比 v1 的 "Latest earnings" section（大概还记得）和 v2 的变化。

告诉学员运行之前先留意这几点（提前说好）：

- v2 的 "Latest earnings" section 有没有在括号里注明来源文件？例如 `(source: sources/AAPL/q1-2026-call.md)`
- 如果 source 是占位符，v2 应该如实说"没有真实新闻数据"，而不是"Apple 宣布了 X"这种编造
- 其他 5 个 section（Snapshot、Fundamentals、Bull/Bear、Kill conditions、What to ask）还和 v1 一样完整吗

---

STOP: 告诉我：

1. 窗口 2 运行 `/brief AAPL` 后，output 是否完整输出了 6 个 section
2. 现在的 "Latest earnings" section：
   - 每条 bullet 里有没有注明来源文件 `(source: ...)`
   - 如果 source 是占位符，Claude 是否如实说明没有真实数据，还是仍然在编造数字
3. 其他 5 个 section 还和 v1 一样吗（没有被删掉）

---

USER: [Waits for student to report v2 brief output]

---

ACTION: When the student responds:

1. **Latest earnings 注明了文件来源，如果是占位符也如实说明没有真实数据**，say "结构性修复已经生效，Claude 现在是真正在读，而不是猜。" Move to Step 5.

2. **Latest earnings 还和 v1 一样（编造数字，没有追溯文件）**，说明 skill 没有读 sources/。排查顺序：
   - 在窗口 2 粘贴："刚运行了 /brief AAPL，Claude 在写 Latest earnings section 之前有没有读取 `sources/AAPL/` 里的文件？如果没有，为什么？显示 skill `company-brief` 遵循的步骤。"
   - 如果 Claude 回答"我没有读 sources/ 因为 SKILL.md 里的 Step 不够清晰"或类似说法，粘贴："重新运行 /brief AAPL，写 Latest earnings section 之前，先读 `sources/AAPL/` 里的所有文件，然后只根据读到的内容写 Latest earnings，每条 bullet 都注明 source 路径。"
   - 如果还是一样，问题出在 Step 3 的修改上。粘贴："显示 `.claude/skills/company-brief/SKILL.md` 里 ## Steps 和 ### 3. Latest earnings 的当前内容" → 如果 "read sources/<TICKER>/" 步骤确实不存在，回到 Step 3 重新粘贴 prompt。

3. **Latest earnings 注明了文件来源，但包含 source 文件里没有的信息**（比如 Claude 写了 source 里没提到的数据点），回答："这是需要注意的 failure 模式。SKILL.md 已经禁止编造 source 了，但 Claude 还是会出现这种情况。粘贴提醒：'重新运行 /brief AAPL，Latest earnings 不能包含 sources/AAPL/ 里没有出现的信息，每条 bullet 必须 quote 或 paraphrase source 文件里真实存在的内容'。"

4. **其他 5 个 section 被删掉了**（只剩 Latest earnings），说明 Step 3 的修改太激进了。粘贴："检查 SKILL.md，Output format 里必须完整包含 6 个 sub-section：Company snapshot、Fundamentals signal、Latest earnings、Bull/Bear、Kill conditions、What to ask。如果有缺失，restore。" Wait. Then re-run /brief.

5. 如果学员用了真实 transcript + Claude 从 transcript 里提取 bullet 效果很好，指出："这就是真实使用的 pattern。sources/ 里的 source 变了，/brief 的 output 就跟着变。你通过选择的 source 来控制质量。"

---

## Step 5: 用 `/context` + model picker 控制成本

skill 变聪明了，但因为多读了 sources/，可能开始消耗更多 token。课程结束之前，要了解 2 件事：

1. **已经用了多少 % 的 context window**（Claude Code 至少有 1 个命令可以查，我会让学员试 2-3 种形式）
2. **现在用的是哪个 model** + 什么时候应该切换到 Haiku / Opus

**诚实说明：** 查看 context 用量的命令名称在不同 Claude Code 版本中可能不同。**我不确定你用的具体版本。** 我们测试一下，如果第 1 个命令不行我有备选。窗口 2 的 Claude 会告诉你你的版本该用什么命令。

ACTION: 把这些 prompt **一个一个** 交给学员，粘贴到窗口 2（不需要同时粘贴）：

**(a) 查看 token 使用量：**

> 我想看这个 session 消耗了多少 % 的 context window。Claude Code 当前版本用什么命令或方式查看？提供 1-2 个在当前版本有效的选项，我来试试。

（有些版本有 `/context`，有些有 `/cost`，有些在底部 statusline 直接显示百分比，有些需要 `/status`。让窗口 2 的 Claude 告诉你你的版本支持哪个。）

**(b) 查看当前 model + 切换方式：**

> 这个窗口现在用的是哪个 model（Sonnet、Opus 还是 Haiku）？当前版本 Claude Code 的切换方式是什么？

**(c) Concept：什么时候用哪个 model：**

（这个是 mental model，不用粘贴到窗口 2，我在窗口 1 说明。）

**我的思路（Paint），简单方法，不是通用规则：**

- **Sonnet** = 默认。80% 的任务用这个就够了。写 /brief、普通 Q&A、改小文件。
- **Opus** = 困难任务，需要深度思考，输出重要。比如做大的 thesis 决策、重构架构、Sonnet 卡住的 debug。
- **Haiku** = 重复性任务，不需要深度思考。比如索引文件、汇总 CSV、分类文档。

Lesson 4 我们会把 /brief 拆分成 3 个 sub-agent，某些 sub-agent（比如"列出 sources/ 里看到的新闻"）可以用 Haiku，因为是机械性工作。现在整个 pipeline 用 Sonnet 就够了。

**成本直觉（我自己用的）：** 如果当前 session 已经用了 context 的 70% 以上但工作还没完成，这就是信号，说明这次对话太长了，或者 output 开始变质。解决方法：开一个新 session，把做过的事整理成简短的 summary 粘贴到新 chat 里，不需要把旧的历史全带过来。很多人把这个叫做 "context refresh"。

---

STOP: 告诉我：

1. 窗口 2 的 Claude 说查看 token 使用量用什么命令？运行后得到了多少 %？
2. 现在用的 model 是 Sonnet、Opus 还是 Haiku？
3. "Sonnet 默认、Opus 只用于困难任务、Haiku 只用于重复性任务"这个思路有道理吗？

---

USER: [Waits for student to report token usage + current model + concept understanding]

---

ACTION: When the student responds:

1. 如果学员得到了真实的 token 百分比，并且清楚知道当前 model，say "好，现在你知道这个工具消耗了多少，也知道用的是哪个 model。以后 session 变长、感觉 Claude 回复变慢的时候，这些信息就有用了。" Move to Step 6.

2. 如果 Claude 推荐的命令用不了（比如这个版本里没有 `/context`），回答："没关系，这些东西在版本之间会变化。再粘贴一次，在窗口 2 问：'我刚才试的命令 [命令名] 不生效。列出当前版本 Claude Code 在 chat 里支持的所有命令，指出哪个可以查看 context/token 使用量。'Claude 会帮你列出来。" Wait for fix.

3. 如果学员说"找不到 statusline / 也不知道用的是哪个 model"，回答："这些东西有时候在 Claude Code 的 settings 页面，不在 chat 里。在窗口 2 的 chat 直接问：'在当前版本的 Claude Code 里如何查看状态（model + token 使用量），逐步说明。'Claude 当前版本知道答案。"

4. 如果学员不理解"什么时候用哪个 model"，回答："简单说就是：默认用 Sonnet。如果它回答不准或判断错了，试试切换 Opus 再问同一个问题。如果任务是列举、计数、提取这类不需要思考的活，试试 Haiku（会快很多）。第一个月内靠试错感受就够了。"

5. 如果学员问"我需要付钱吗"，如实回答："我不清楚你具体用的是哪种套餐。如果你用的是 Anthropic 的 Max 订阅，切换 model 可以，但有月度配额。如果用的是 API key 按调用计费，Sonnet vs Opus vs Haiku 价格相差 5-10 倍。具体去 console.anthropic.com 或你的 claude.ai 账单页查看。" 不要编造具体数字。

---

## Step 6: Lesson 结束，bonus pattern + 收尾

（这一步在窗口 1 进行，不需要在窗口 2 粘贴任何内容。）

在关闭 Lesson 3 之前，有 3 件事我想让你知道，但今天不需要去做：

### Bonus 1: 为什么只用 earnings transcript？NotebookLM 这类工具在哪里？

今天我们只用 earnings transcript 作为 source，因为它直接来自公司，不是别人解读后的新闻。但有时你想放多个 source（10-K + transcript + 新闻稿 + 你信任的新闻）。问题是 source 越多，消耗的 Claude context 就越多。

**NotebookLM** 这类 Google 工具可以解决这个问题。把多个 source 放进一个 notebook，问 Q&A，然后把答案以 md 格式保存回我们的 sources/ 里。NotebookLM 起到了 **upstream curator** 的作用，然后再把整理好的内容传给 Claude Code。

**Two-tab NotebookLM workaround**，今天就可以用：

1. 在浏览器 tab 1 打开 NotebookLM（notebooklm.google.com），为你看的股票创建 notebook（比如 "AAPL Research"），放入 source：PDF 的 10-Q、transcript、你信任的新闻
2. 在 NotebookLM 里问："用 source 里的内容总结 AAPL 最近 30 天的重要新闻，输出为 markdown bullet，并附上 source 链接"
3. 把答案复制，粘贴到窗口 2 的 `sources/AAPL/2026-notebooklm-summary.md`
4. 运行 `/brief AAPL`，skill 读取这个 summary 就和读其他 source 一样

NotebookLM 是多文件 source 的整理工具，paste-from-file（我们刚才做的）是两个工具之间的桥梁。今天不需要做，知道这个 pattern 就够了。

### Bonus 2: Source curation discipline（选 source 的习惯）

/brief 的 source 质量 = 你放入的 source 质量。**这是你能控制的。**

- 不好的 source：随机 tweet、不认识的人写的博客、"股票大师"YouTube
- 好的 source：公司的 IR 页面、SEC filing、公司官方 earnings call 的 transcript、你订阅的 FT/WSJ

这不是规则，而是习惯。每个月精心整理 1 支股票的 source，6 个月后你就有了 skill 能真正使用的资料库。

### Bonus 3: 如果觉得这一切太费时费力

有办法把整个流程自动化。我做了一个相关视频：https://youtu.be/nnD1w2hlAdk?si=zVdb4-Sf0VujJcN1

如果你想让系统自动积累 source 而不是每次手动粘贴，可以看看。

---

STOP: 以上 3 个 bonus pattern 有没有道理？有的话输入 "ok"，有问题在关闭前尽管问。

---

USER: [Waits for student to confirm understanding or ask questions]

---

ACTION: When the student responds:

1. 如果学员说 "ok"，进入 wrap up + handoff。
2. 如果问"我需要安装 NotebookLM CLI 吗"，回答："这门课程里不需要。CLI 对初学者不友好（需要安装 Python + Google OAuth）。NotebookLM web + paste-from-file = 80% 的情况下是同样的 pattern，效果差不多。CLI 等你的工作流需要扩展的时候再考虑。"
3. 如果问"Lesson 4 怎么把 /brief 拆分成 sub-agent，那里会切换 model 吗"，回答："对，Lesson 4 里某些 sub-agent（比如读 sources/ 然后提取 bullet 的那个）可以切换到 Haiku，因为是机械性工作。负责判断 Bull/Bear 和 Kill conditions 的那个用 Sonnet 或 Opus。拆分后你会看到成本自然下降。"
4. 如果问"如果 Claude 能直接读 PDF，我可以直接把 10-K PDF 放进 sources/ 吗"，回答："可以，当前版本的 Claude Code 支持直接读 PDF。注意 10-K 很大（200+ 页）会消耗很多 token。Lesson 5 或进阶内容会讨论如何处理大 PDF 的 chunking。现在先用重要 section 的节选就够了（MD&A、Risk Factors）。"

---

## Step 7: 检查确认 + 结尾

关闭 Lesson 3 之前，检查清单：

1. 项目根目录有 `sources/` folder + `sources/README.md`
2. `sources/<TICKER>/<文件名>` 至少有 1 个文件（占位符或真实内容）
3. SKILL.md 已修改：Steps section 有"读取 sources/<TICKER>/"，Latest earnings section 强制要求追溯文件
4. 重新运行 `/brief <TICKER>`：Latest earnings section 在括号里注明了 source 路径，或者诚实说明占位符里没有数据
5. 知道你的 Claude Code 版本中查看 token 使用量的命令，并且知道这个 session 用了多少 %
6. 知道当前用的是哪个 model，以及 Sonnet 默认 / Opus 用于困难任务 / Haiku 用于重复性任务 这个 concept
7. 窗口 2（folder `my-first-project`）还保持打开，Lesson 4 会继续用

---

STOP: 以上 7 项都通过了吗？在窗口 1 回复。

---

USER: [Waits for student final checklist confirmation]

---

ACTION: When the student responds:

1. 如果通过 6-7/7，say "完整通过，Lesson 3 完成。/brief 现在读取真实的 external source，你也开始了解自己 session 的成本。" Move to "What just happened" + Common Stumbles + handoff.
2. 如果通过 4-5/7，聚焦修复还没完成的部分。第 3 项或第 4 项如果还没通过，在进入 Lesson 4 之前必须先完成（这两项是结构性前提，Lesson 4 会在 v2 brief 的基础上继续构建）。
3. 如果通过不足 4/7，建议回到卡住的步骤。第 5、6 项（成本 / model）如果还不清楚，可以部分通过，知道有哪些命令可以试就行，细节在多用几次后自然会熟悉。

---

## What just happened（简短总结）

在过去约 25 分钟里，你做了：

1. 理解了 training cutoff 是什么，以及为什么 /brief v1 的 Latest earnings 还比较弱
2. 创建了 `sources/` folder + 放入第一个 source（占位符或真实内容）
3. 修改了 SKILL.md，让它在写 Latest earnings 之前先读 `sources/<TICKER>/`，并要求在 output 里追溯文件
4. 运行 /brief AAPL v2，看到 Latest earnings section 现在从真实 source 读取
5. 了解了你的 Claude Code 版本中查看 token 使用量的命令，以及根据任务选择 model 的 pattern

/brief 现在比之前诚实多了。Latest earnings section 可以追溯到文件，而不是"Claude 根据概率猜出来的"。

### 关闭 Lesson 之前，如何发现 Claude 在编造

skill 确实强制要求追溯 source 了，但 Claude 仍然可能出错。学会自己发现这种情况的 3 个信号：

- **Claude 在编造的信号：** 具体数字（revenue、margin、%）或具体的高管名字，但 section 里没有注明 source 路径。真实的内容每条都能追溯到 sources/ 里的文件。
- **用 grep 验证：** 打开 sources/<TICKER>/ 里的文件，搜索 Claude 引用的词语或数字。如果在文件里找不到 = 编造。也可以在窗口 2 问："在 sources/AAPL/q1-2026-call.md 里搜索 [你怀疑的词或数字]，找到了吗？"
- **铁律：** 如果 /brief 引用了 source 文件里不存在的数字 = 是编造出来的，不是真实工作。重新运行 + 提醒"每条 bullet 都必须追溯 sources/ 里的文件"。

目前还比较弱的地方：

- 每个 section 顺序处理，消耗 token（Lesson 4 拆分为 3 个并行 sub-agent，某些 sub-agent 可以用 Haiku，降低成本）
- 只能在你的电脑上单独使用（Lesson 5 部署 showcase）

但现在 /brief 的 pipeline 已经有 4 层了：skill SOP + voice + external source + cost awareness。这是你自己的投资工具的框架。

---

## Common stumbles（如果在某处卡住了）

- **Latest earnings 还和 v1 一样，没有追溯文件：** SKILL.md 没有读取 sources/。按照 Step 4 ACTION 第 2 条：在窗口 2 问 Claude 为什么，并显示 skill 当前的步骤。如果 Steps section 里确实没有 "read sources/" 步骤，回到 Step 3 重新粘贴 prompt。
- **Claude 找不到 `sources/`：** 检查路径，必须是 `sources/<TICKER>/` 放在项目根目录（和 `briefs/`、`.claude/` 同级）。不能放在 `.claude/sources/` 里。如果位置不对，在窗口 2 粘贴："把 sources/ 移到项目根目录。"
- **放了 source 文件但 Claude 不读：** 可能是文件编码问题（某些 Claude 版本不支持的二进制 PDF）。试试先保存为 `.md` 或 `.txt` 纯文本格式。如果确认支持 PDF，在窗口 2 问："能读取 `sources/AAPL/<文件名>.pdf` 吗？显示第一段。"
- **PDF 很大消耗大量 token：** 200 页的 10-K 消耗 100K+ token。用重要 section 的节选（MD&A、Risk Factors）代替。后续 Lesson 会讨论 chunking。
- **`/context` 或 `/cost` 不被识别：** 你的 Claude Code 版本可能用不同的名字。在窗口 2 问："列出这个 session 中支持的所有 slash 命令。" Claude 会帮你枚举。
- **在 chat 里切换不了 model：** 某些版本 model picker 在 settings / preference 页面，不在 chat UI 里。在窗口 2 问："在当前版本的 Claude Code 里切换 model 的具体 UI 步骤是什么？" Claude 当前版本知道。
- **Latest earnings bullet 有 source 路径但路径是错的：** Claude 创建了不存在的路径。粘贴提醒："Latest earnings 里的每个路径都必须验证 `sources/<TICKER>/` 里确实存在。显示实际的文件列表再写。"
- **把 prompt 粘贴到了错误的窗口：** 所有 prompt 都必须粘贴到窗口 2。如果不小心粘贴到了窗口 1（我说话的这个窗口），我会像普通 Claude 一样回答，但文件会创建在课程 folder `ltd-ai-101` 里，不是你的 folder。删掉误创建在 `ltd-ai-101` 里的文件，然后切换到窗口 2 重新粘贴。

如果真的找不到解决方法，在课程视频下面留言，我也是刚学的。

---

## 准备好进入 Lesson 4 了吗

在进入下一课之前，再确认一次：

- 有 `sources/<TICKER>/` folder + 至少 1 个 source 文件
- SKILL.md 已修改，在写 Latest earnings 之前先读 sources/
- 运行 /brief <TICKER>，Latest earnings 的 output 可以追溯回 source 路径
- 知道查看 token 使用量的命令 + 知道当前用的 model
- 窗口 2（folder `my-first-project`）还保持打开

在这个窗口（窗口 1 = `ltd-ai-101`）输入 `Start Lesson 4`，并保持窗口 2 打开。

---

STOP: 以上 5 项都通过了吗？如果都通过，输入 "Start Lesson 4"。如果还有缺漏，告诉我是哪一项，我们先补好再继续。

---

USER: [Waits for student to confirm readiness or report missing artifact before moving to Lesson 4]

---

ACTION: When the student types "Start Lesson 4" or anything that signals they're ready (e.g., "准备好了", "继续", "next lesson"), read the file at `lesson-modules/4-subagents/CLAUDE.md` and begin Lesson 4 from its instructions.

If they ask a question or want to revisit something from Lesson 3, answer it. Don't move on until they say they're ready.

If the file `lesson-modules/4-subagents/CLAUDE.md` doesn't exist yet (course is still being shipped lesson by lesson), tell them: "Lesson 4 还没有发布。这门课程是分批发布的。保留好 sources/ 和 SKILL.md v2，Lesson 4 会直接在你的 /brief v2 基础上继续，把它拆分成 3 个并行的 sub-agent。到时见。"
