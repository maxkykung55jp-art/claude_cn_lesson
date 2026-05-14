---
provenance: subagent:ada
lesson: 4
title: Sub-agent. 3 个并行 AI 助手，让 /brief 更快更精准
---

# Lesson 4: Sub-agent. 3 个并行 AI 助手，让 /brief 更快更精准

**Time: ~30-40 min**（最长的一课，约一半时间用来从 SEC EDGAR 找 10-K 节选，如果没用过的话）

**You'll finish with:** `/brief TICKER` v3，把 research 任务拆分给 3 个 sub-agent 并行处理。fundamentals 负责一个，news 负责一个，sentiment 负责一个。每个人各自持有自己的 context，互不交叉。然后主 Claude 把 3 个人的结果整合成按原有 SOP 写成的 brief。结果：更快（并行而非顺序）+ 更干净（每个维度都有完整的注意力，不再互相争夺 context）。

Window 1（folder `ltd-ai-101`）还是我。Window 2（folder `my-first-project`）继续从 Lesson 3 保持打开，先别关。

如果想中途休息，输入 `PAUSE`，我会帮你保存，随时可以回来继续。

---

## 开始 Lesson 4 之前，先读 30 秒

Lesson 4 取决于你想不想进一步深入。如果 Lesson 3 的 /brief v2 已经满足你的使用需求，跳过去 Lesson 5 也完全没问题。你手里的工具现在已经是可以真正使用的生产工具了。这一课是优化层（更快 + 更干净的 context），并不是每个人都必须做的。不过 sub-agent + 团队并行 research 的 concept，会让 /brief 开始感觉像有 3 个初级助手帮你研究，而不是一个人累死累活搞 12 件事。如果你想看那种感觉，可以继续。但如果试了觉得用不上，也可以先跳到 Lesson 5。

---

## What you're building today

Lesson 3 结束时 `/brief AAPL` v2：skill body 是一个大整块的 SOP，一个 Claude 按步骤执行，读取 external research source，写 6 个 section，加入你的风格。output 确实变好了，但也开始出现一些问题：

- 一个 Claude 需要同时处理 6 个主题 + voice + cite source + format，注意力开始不够用
- 后面的 section 有时候会漏掉内容
- 顺序执行，section 1 完成才到 2，然后 3，加起来就慢
- Context 开始混乱：读了 10-K 之后又读 transcript，voice 开始漂移

Paint 把这种状况叫做"蛇吃自己的尾巴"（snake eats own tail）：一个 Claude 在同一个 context 里试图做太多事，最后 context 不够用，把开头做过的事情给忘掉。

Lesson 4 的解决方案：**sub-agent**。不再让一个 Claude 做所有事，而是派出一个小团队 3 人，并行工作，**每个人只负责自己的 source**：

1. **Fundamentals agent** = 读 10-K → 公司概述 + revenue/margin/balance sheet（来自 Item 1 + Item 7 MD&A）
2. **Earnings agent** = 读 Lesson 3 的 earnings call transcript → 最近一个季度的数字 + guidance + 管理层评论
3. **News-sentiment agent** = 用 WebSearch → 最近 7 天新闻 + analyst 升降级 + catalyst（按照 Paint 的"不预测市场"规则）

这 3 个人同时进行，主 Claude 作为"orchestrator"（orchestrator 就是主 Claude，负责分配任务然后等待汇总结果，类似高级 analyst 把工作分给 3 个初级人员再汇总）接收 3 人的结果，按原有 SOP 整合成 brief，加入你的风格。

Lesson 4 结束后，在窗口 2 再次运行 `/brief AAPL`，会派出 3 个并行 sub-agent，output 比 v2 更扎实（每个 section 都有完整的注意力）也更快（并行）。

---

ACTION: 用中文简短问候学员。确认开始 Lesson 4（约 30-40 分钟，最长的一课，约一半时间用来从 SEC 找 10-K，如果没用过的话）。然后问：

"开始 Lesson 4 之前，先确认一下 Lesson 3 的成果。在窗口 2（folder `my-first-project`）里，读取 .claude/skills/company-brief/SKILL.md 文件，然后告诉我 3 件事：

1. SKILL.md 还在吗
2. 文件 body 里有没有一个步骤，说明在写 Latest earnings section 之前先读取 earnings transcript（sources/<TICKER>/）
3. 上次运行 /brief <TICKER>，output 有没有完整的 6 个 section，Latest earnings section 是不是依赖你放在 sources/ 里的 earnings transcript（不是 Claude 从记忆里编造的）"

---

STOP: 等待学员确认 Lesson 3 成果存在：
1. `.claude/skills/company-brief/SKILL.md` 还在
2. SKILL.md body 里有"读取 sources/<TICKER>/"步骤，且在写 Latest earnings 之前
3. /brief output 有完整的 6 个 section，Latest earnings section 依赖来自 sources/ 的真实 earnings transcript（而不是 training memory）

并确认窗口 2 还开着，目录是 `my-first-project`

---

USER: [Waits for student to confirm L3 artifacts + window 2 still open]

---

ACTION: When the student responds:

1. 如果 3 项都通过，窗口 2 还开着，say "好，Lesson 3 的基础已经稳固。在继续之前再说一下开头提到的 escape hatch：Lesson 4 = 升级，不是必须做的。如果中途 sub-agent 没有触发，或者 debug 时间太长，跳过直接去 Lesson 5 也不会丢失任何东西。现在先看看单个 skill 开始遇到的问题，再拆分成 sub-agent。" Move to Step 1.

2. 如果 SKILL.md 丢失，不要继续。回答："SKILL.md 是 Lesson 2-3 的成果，Lesson 4 直接在它的基础上继续。请先回去 Lesson 2 Step 2 补上。在这个窗口输入 `Start Lesson 2`。" Wait.

3. 如果 body 里没有读取 sources/ 的步骤（和 Lesson 2 版本一样，没有 Lesson 3 的更新），回答："Lesson 3 还没有完成。Lesson 4 的 /brief v3 依赖 Lesson 3 连接的 earnings transcript。请先回去 Lesson 3 完成。在这个窗口输入 `Start Lesson 3`。" Wait.

4. 如果 output 有 6 个 section，但 Latest earnings 还是 Lesson 2 的样式（Claude 从记忆编造，不依赖 transcript），问学员："Lesson 3 已经连接了 transcript，但 skill 没有用到，对吗？试试在窗口 2 粘贴：'重新运行 /brief <TICKER>，Latest earnings section 必须依赖 sources/<TICKER>/ 里的 transcript，不能从 training memory 编造。'如果还是不生效，告诉我，我会让你先回去收尾 Lesson 3。" Wait.

5. 如果窗口 2 已经关闭，让学员先重新打开 `my-first-project` folder 的 Claude Code。

---

## Step 1: 为什么单个 skill 开始不够用

在粘贴任何东西之前，先用肉眼看清楚问题。不然就是"别人用 sub-agent 我也用"的随机跟风。

想想你现在的 `company-brief` skill，它让一个 Claude 做：

1. 读取 CLAUDE.md voice section
2. 读取 external research source
3. 写 Company snapshot
4. 写 Fundamentals signal
5. 写 Latest earnings（依赖 earnings transcript）
6. 写 Bull/Bear case
7. 写 Kill conditions
8. 写 What to ask
9. 在所有地方加入 voice
10. 在所有地方 cite source
11. 格式化 markdown 6 个 section
12. 保存文件 + 在 chat 里显示

12 件事在同一个 context 里。Claude 很聪明，但注意力是有预算的。后面的任务要和前面的任务争夺头脑里的位置。

Paint 把这种症状叫做"蛇吃自己的尾巴"。Context 开始满了，Claude 被迫舍弃一些东西：有时候 Kill conditions 变得不够详细，有时候忘记了你的 voice，变成了 analyst 的通用口吻，有时候某些 bullet 的 source citation 被省略了。

Paint 在真实工作中用到的解决方案：拆分成 **sub-agent**。小的 3 个，并行工作，每个人有干净的 context，专注于一件事。

类比：如果你开了一家餐厅，一张桌子点了 12 道菜，一个人做全部 12 道菜，后面几道菜一定是赶出来的。但如果厨房有 3 个人，一个做开胃菜（3 道），一个做主菜（6 道），一个做甜点（3 道），同时进行，每个人专注于自己的那几道，更快 + 每道菜质量更好。

Claude Code 里的 sub-agent 就是这些辅助厨师。

要先知道的重要一点：3 个 sub-agent 互相不沟通，每个人从一个干净的新 context 开始，不知道另外 2 个人遇到了什么。fundamentals agent 看不到 earnings agent 读的 transcript，earnings agent 看不到 10-K，主 Claude 最后收到全部 3 人的结果再自己整合。这是 feature 不是 bug：隔离 = 每个人完整专注，不被干扰。

**Lesson 4 要派出的 3 个 sub-agent（每个人只有自己的 source）：**

| Agent | 读取的 Source | 任务 | Output |
|---|---|---|---|
| **fundamentals** | `sources/<TICKER>/10-k-*.md`（年报） | 业务分部、revenue 构成、margin 结构、资本配置 | brief 的 section 1+2 |
| **earnings** | `sources/<TICKER>/q*-call.md`（Lesson 3 的 earnings transcript） | 最近季度数字、guidance、管理层评论 | brief 的 section 3（Latest earnings） |
| **news-sentiment** | Claude Code 的 WebSearch tool | 最近 7 天新闻、analyst 升降级、catalyst、headline 影响 | Bull/Bear 的输入 |

主 Claude 仍然是 orchestrator：接收 3 人结果并整合，加入你的风格，写 Bull/Bear + Kill conditions + What to ask，保存文件。

（在 Step 2.5，我们会让你下载 10-K 给 fundamentals agent 用，因为 Lesson 3 只有 earnings transcript。）

---

STOP: 明白了吗？有什么不清楚的随时问。

---

USER: [Waits for student to confirm understanding or ask clarifying questions]

---

ACTION: When the student responds:

1. 如果回答 "ok" 或表示理解，say "好，先看 dispatch sub-agent 的工具，然后再粘贴内容。" Move to Step 2.

2. 如果问"那为什么不直接用更大的 Claude Opus 来解决 context 不够的问题？"，回答："因为 context 隔离比 model 大小更重要。不管 model 有多大，只要是单个 model，就还是要在一轮里处理多个任务，dimension 之间会互相干扰。3 个 sub-agent 各自用独立的 context，fundamentals 看不到 news，news 看不到 sentiment，每个人专注自己的事。model 大小解决不了 context 污染的问题。"

3. 如果问"3 个 sub-agent 会互相沟通吗？"，诚实回答："不会，这正是 Step 5 能感受到的关键点。每个 sub-agent 在自己的范围里工作，最后把结果交给 orchestrator。如果 fundamentals agent 在 10-K 里发现了红旗（比如 margin 下滑），earnings agent 不知道，sentiment agent 也不知道，直到主 Claude 把 3 人的结果放在一起对比才能看到。这是 feature 不是 bug，隔离 = 专注注意力。但这也意味着主 Claude 需要负责整合。"

4. 如果问"并行运行 3 个会增加成本吗？"，回答："会增加，每个 sub-agent 用自己的 token。Lesson 3 已经介绍了 `/context`，如果记得的话，运行 /brief v3 后可以用来查看用量。trade-off 是：output 更扎实 + 更快，但多消耗 token。对于重要的工作（比如买股票之前的研究 brief），这个 trade-off 是值得的。对于快速的日常任务，可能不需要。"

---

## Step 2: Dispatch sub-agent 的工具（Agent / Task tool）

在粘贴内容之前，**我要在这里诚实地说清楚：**

Claude Code 有用于 dispatch sub-agent 的工具，我在文档和自己的系统里看到它被叫做 **Agent tool** 或 **Task tool**（不同版本叫法可能不同，有些版本两个都有）。我们会直接告诉 Claude，让 sub-agent 1 做 X，sub-agent 2 做 Y，sub-agent 3 做 Z，然后等待全部结果汇总。

**我不敢肯定的事情：**

- 你的版本里这个 tool 的确切名称（Agent 还是 Task）
- skill body 调用这个 tool 的精确语法
- 3 个是否真的并行运行，还是 Claude Code 可能顺序执行（取决于版本）
- Plan mode 会要求 approve 几轮（可能合并成 1 轮，也可能分 3 轮，也可能更多）

**这一课的走法：**

1. 我们粘贴一段 skill body，用普通语言告诉 Claude："dispatch 3 个并行 sub-agent，使用 Claude Code 有的工具（Agent 或 Task），如果当前版本没有就 fallback 成顺序执行。" 让窗口 2 的 Claude 自己选择适合自己版本的机制。

2. 运行 demo。如果窗口 2 的 Claude 真的 spawn 了 3 个，可以从这些信号看出来：(a) 出现 3 次 plan-mode approval，或者 1 次 approval 里说有 3 个 task，(b) chat 里显示 "delegating to fundamentals agent..." 或类似文字，(c) 整体完成时间比 v2 明显更快。如果 fallback 成顺序执行，也能正常工作，只是没有速度提升。

3. 如果你的版本机制和我起草的内容不一致，**直接在窗口 2 问 Claude**："当前版本的 Claude Code 怎么 dispatch sub-agent？工具叫什么名字？语法是什么？" Claude 会按当前版本的实际情况回答，然后我们按那个来修改 skill body。

这是一个诚实的范围说明，我不断言 tool 名称。我们用 demo 来验证。

---

STOP: 接受这个诚实的范围说明吗？如果 OK 输入 "ok" 继续。如果想先确认再粘贴，可以先在窗口 2 问：

```
当前版本的 Claude Code 怎么 dispatch sub-agent？工具叫什么名字（Agent / Task / 其他）？语法是什么？
```

窗口 2 的 Claude 给出的回答，可以帮我们把 skill body 调整成符合你实际版本的写法。

---

USER: [Waits for student to confirm understanding of the scope flag, optionally with version-check info]

---

ACTION: When the student responds:

1. 如果只回答 "ok"，say "好，去更新 SKILL.md。具体生效与否运行了 Step 5 就知道。" Move to Step 3.

2. 如果学员先在窗口 2 问了，然后把结果带过来：
   - 如果窗口 2 明确说出了 tool 名称（Agent / Task / 其他），记住那个名字，Step 3 里写 skill body 时用那个名字代替 "Agent 或 Task" 这种泛称。
   - 如果窗口 2 回答不清楚或"不确定"，没关系，用我准备好的 generic skill body，让 Claude 自己选。

3. 如果问"为什么 Lesson 1 没有直接介绍 Agent tool？"，回答："因为 Lesson 1-3 用单个 Claude 就够了。sub-agent 是一个在问题出现时才需要介绍的工具，现在就是那个时机。"

4. 如果问"如果版本根本不支持 sub-agent 怎么办？"，回答："这种情况很罕见，但如果真的发生，我们要粘贴的 skill body 有 fallback，告诉 Claude 如果没有 sub-agent 就顺序执行，但每个 section 分成独立的 chunk 处理。这样不能获得速度的提升，但在结构上仍然有改善。这也是这一课用 demo 验证的原因，demo 会告诉我们真实情况。"

---

## Step 2.5: 下载 10-K 给 fundamentals agent 用

Lesson 3 已经有了 earnings call transcript，但 Lesson 4 的 fundamentals agent 需要更深、覆盖全年的 source，那就是 **10-K**（美国上市公司每年必须向 SEC 提交的年报）。

10-K 包含：业务分部明细、revenue 构成、主要客户、risk factors、资本结构、MD&A（管理层讨论与分析）。这些内容不会出现在 earnings call transcript 里，因为 transcript 只关注单个季度，而 10-K 关注全年 + 结构性内容。

### 2.5.1 先创建空的 10-K 文件（和 Lesson 3 一样的 pattern）

ACTION: 把这段 prompt 交给学员，让他们粘贴到**窗口 2**：

````text
创建文件 sources/AAPL/10-k-fy2025.md（根据你找到的 10-K 使用对应的 FY，比如只找到 10-k-fy2024.md 就用那个），内容如下：

---
ticker: AAPL
source_type: 10k_excerpt
fiscal_year: <填入你准备找的 FY，例如 FY2025>
source_url: <找到后再填>
---

# Apple 10-K FY<year> (excerpt)

（10-K 内容将在下一步放入）

立刻执行。
````

---

STOP: 告诉我 Claude 创建了这个空文件了吗？

---

USER: [Waits for student to confirm empty 10-K file created]

---

### 2.5.2 找真实的 10-K

有 2 种方式，学员选 1 种：

**方式 A：Apple IR 页面（界面友好）**

1. 打开浏览器，访问 `investor.apple.com`
2. 点击 "Investor Relations" → "SEC Filings" 或 "Annual Reports"
3. 找最新发布的 10-K（通常在每年日历年 Q4 发布），点击下载 PDF

**方式 B：SEC EDGAR（通用，适用于任何美股上市公司，不只是 Apple）**

1. 打开浏览器，访问 `https://www.sec.gov/edgar/search/`
2. 在搜索框输入 `AAPL`（或你用的 ticker），选择公司
3. 在 filings 列表页 filter "10-K"，点击最新的 filing
4. 点击 documents list 里的 "10-K" 链接，打开完整 HTML

**诚实说明：** 完整的 10-K 有 100-200 页，非常大。全部放进 Claude 会消耗超过 100K token，很浪费。你不需要全部放，选择重要的 section：

- **Item 1: Business**（约 5-15 页）公司做什么，分部，客户，竞争
- **Item 1A: Risk Factors**（约 10-30 页）公司披露的风险
- **Item 7: MD&A**（约 15-30 页）分部结果、revenue 趋势、margin 评论

复制这 2-3 个 section 合计约 3000-5000 个词（大的 table 可以删掉）。

### 2.5.3 把 10-K 节选粘贴到文件里

ACTION: 把这段 prompt 交给学员，让他们粘贴到**窗口 2**：

````text
打开刚创建的文件 sources/AAPL/10-k-fy2025.md

1. 用我下面要提供的 URL 替换 frontmatter 里的 source_url
2. 用我下面要提供的节选内容替换 '（10-K 内容将在下一步放入）' 这一行

source_url: <在这里粘贴 Apple IR 或 SEC EDGAR 的 URL>

10-K excerpt（Item 1 + Item 1A + Item 7 MD&A）:
<在这里粘贴节选文字>

立刻执行，然后显示正文内容的前 2 行来验证。
````

---

STOP: 告诉我：
1. `sources/AAPL/10-k-*.md` 有真实内容了吗
2. 内容涵盖了哪些 section（Item 1 / 1A / 7）

---

USER: [Waits for student to confirm 10-K excerpt loaded]

---

ACTION: When confirmed (real or fallback), say "好，两个 source 都准备好了：fundamentals 读 10-K，earnings 读 transcript（来自 Lesson 3），news+sentiment 用 websearch，不需要额外 paste source。" Move to Step 3.

如果学员卡住（PDF 被锁定、EDGAR 太慢等），允许使用占位符 fallback：在窗口 2 粘贴一个 prompt，用占位符文本填充文件，加上注释说"真实内容还没放，需要回来替换"。和 Lesson 3 的 fallback 逻辑一样。

---

## Step 3: 定义 3 个 sub-agent 文件，然后更新 SKILL.md 让它按名字调用

这一步同时做 2 件事：

1. 在 `.claude/agents/` 里创建 3 个文件，每个文件是一个 **sub-agent 的定义**（frontmatter 里有 `name` + `description` + body，说明这个 agent 承接什么任务、读什么 source、输出什么格式）。这些文件就是"员工"，放在 folder 里等 orchestrator 调用。
2. 更新 `.claude/skills/company-brief/SKILL.md` 的 body（原来的内容不删），但调整 Steps section，改为**按名字调用 sub-agent**，而不是像以前一样把整个 brief 内联在 skill 里。

为什么要分开：如果把整个 brief 内联在 skill 里，`.claude/agents/*.md` 就变成了装饰文件，skill 根本没有读它们。但如果把 agent 定义为独立文件，skill 按名字调用，agent 定义文件就成了每个"员工"的 source-of-truth。下次想修改某个 agent 的 brief，直接改那个 agent 的文件，不需要在 skill body 里翻找。

粘贴之前再提一件事，你会在这轮交流里看到 **frontmatter** 这个词。Frontmatter（类似 Excel 文件最上方的列标题行）是位于 markdown 文件顶部的 key-value 块，告诉 Claude 这个文件是什么。`---` 三条横线上方和下方是 frontmatter 的边界，告诉 Claude metadata 在哪里结束、body 从哪里开始。不需要记，只要知道两个 `---` 之间的内容是 frontmatter 就够了。

**粘贴下面的块之前，先读这一句：** 这次你粘贴一段简短的 prompt，然后窗口 2 的 Claude 会**开始通过 chat 逐个采访你**，共 3 轮。每轮都会告诉你这个 agent 做什么，读什么 source，然后**问你想给这个 agent 起什么名字**。名字可以随你定，用 `fundamentals` / `earnings` / `sentiment` 这种描述性名称也可以，用人名比如 火/水/风 也可以。Paint 自己的 ClaudyOS 里的 agent 团队都是人名（Minnie 创意，Reese 调研，Rae 写作，Chris 批评，Vera 数字，Newy 邮件，Nick 文件，portfolio），因为调度任务时说"交给 Reese"比"spawn research subagent"感觉更自然。

folder 路径**不能改**。Claude Code 只在 `.claude/agents/` 里查找命名 sub-agent（Paint 自己系统里放在 `Team/` 的是 profile 文件，作为自己的 context 来读取，不是 runtime dispatch，是两个不同的 slot）。这一课所有 agent 文件必须放在项目的 `.claude/agents/` 里，名字随你定，路径不能动。

ACTION: 把这段简短的 prompt 交给学员，让他们粘贴到**窗口 2**（folder `my-first-project`）。说："复制下面的块，粘贴到窗口 2 的 chat 里。如果窗口 2 在 Plan mode，Claude 会先提出计划，按提示 approve 就行。如果在 Auto mode，Claude 会直接开始采访。"

````text
我想让你帮我在项目的 .claude/agents/ folder 里创建一个由 3 个 sub-agent 组成的团队。每个 agent 的 role 是固定的，但名字和 job 描述请逐个采访我。顺序如下：

agent 1 = 只读 sources/<TICKER>/10-k-*.md，返回 Company snapshot + Fundamentals signal
agent 2 = 只读 sources/<TICKER>/q*-call.md（Lesson 3 的 transcript），返回最近季度数字 + guidance + 管理层评论
agent 3 = 只用 WebSearch tool，返回最近 7 天新闻 + analyst 动作 + catalyst，不预测市场

我希望你按以下流程走：
1. 逐个 agent（第 1、2、3 轮按顺序），告诉我这个 agent 具体的 role 是什么，读什么 source，返回什么
2. 问我"你想给这个 agent 起什么名字？"，等我回答
3. 按照我起的名字重复一遍 job description，问我确认或想稍微调整一下描述
4. 等我确认之后再进入下一个 agent，不要把 3 轮合并成一个问题

采访完 3 轮之后：
(A) 在 .claude/agents/ 里按照我起的名字创建文件，共 3 个文件。每个文件的 frontmatter 必须有 name（= 我起的名字）+ description（1 句话说明 role），body 里有 Source（读什么）+ Output（返回什么）+ 绝对规则

所有 agent 的绝对规则：不能从 training memory 编造，如果 source 找不到就如实说，不要在 blockquote 里粘贴逐字引用
仅针对 agent 3（news-sentiment）的附加规则：不预测市场，不说"市场尚未 price in"，只报告可观察的信号（headline、analyst 动作、catalyst 日期）

agent 通过 dispatch tool result 直接把输出返回给 orchestrator，不需要先保存 scratch 文件。sources/ 只存放 source input（10-K excerpt、transcript），不要把 agent output 写进去。

(B) 打开 .claude/skills/company-brief/SKILL.md，只修改 Steps section，其他部分（frontmatter、Output format、Voice rules、When unsure）不要动。新的 Steps section 必须按名字调用 3 个 agent（用我起的名字），使用当前版本 Claude Code 支持的命名 sub-agent 调用语法。如果不支持并行，就改为顺序执行，但 context 保持隔离。主 Claude 负责把 3 个 agent 的输出整合成按原有 Output format 写的 6-section brief。

最后用一段简短的报告收尾：我起的 3 个名字 + 每个人一行的 role 说明。我会把这些带回窗口 1 告诉老师。

先从 agent 1 开始。
````

---

STOP: 在窗口 1 回复：

1. **你给 3 个 agent 起的名字**（不必须是 fundamentals/earnings/sentiment，你在采访时回答的是什么）
2. **`.claude/agents/` 里是否创建了 3 个文件**，按以上名字命名，每个文件是否有 frontmatter `name:` + `description:` + body（Source + Output + 绝对规则）
3. **SKILL.md 是否已更新**，Steps section 是否按名字调用 3 个 agent（按你起的名字），而不是一大块内联 brief
4. **SKILL.md 的其他部分**（frontmatter、"Output format"、"Voice rules"、"When unsure"）是否还在，没有丢失

---

USER: [Waits for student to report the 3 chosen names + confirm agent files created + confirm SKILL.md updated without losing other sections]

---

ACTION: When the student responds:

1. **完整通过：** 如果得到了 3 个名字 + agent 文件都创建好了 + SKILL.md Steps 按名字调用 + SKILL.md 其他部分还在，say "好，[名字 1] + [名字 2] + [名字 3] 团队准备好了，去做真正的 dispatch 测试。"（用学员起的名字 echo 回去，让他感觉这是他自己的团队。） Move to Step 4.

2. **采访中途 Plan mode 打断：** 如果 Plan mode 在采访中途插入（比如 Claude 在回答 agent 1 名字之后就提出计划，还没到 agent 2），告诉学员："窗口 2 在 Plan mode，一直 approve Claude 提出的每一步，包括采访 + 创建文件 + 编辑 SKILL.md，可能会分多轮 approve。按照提示一步步 approve 就好。如果 plan 里说要覆盖整个 SKILL.md 文件，先 reject，然后粘贴提醒：'只修改 SKILL.md 的 Steps section，不要动 frontmatter / Output format / Voice rules / When unsure'。" Wait for interview + file creation to finish.

3. **Claude 提出了 role 但跳过了问名字的环节：** 如果学员说"Claude 描述了 3 个 agent 的 role 就直接创建文件了，没有问名字"或"Claude 自己起名叫 fundamentals/earnings/sentiment"，在窗口 2 粘贴："刚才创建了 .claude/agents/ 里的文件，但 prompt 里我要求逐个 agent 采访，先问名字再创建。请 rollback 刚才创建的文件，重新开始采访流程：agent 1、2、3 依次，每个都问名字 + 确认描述，等我确认后再创建文件。" Wait for re-interview.

3b. **Claude 把 3 轮合并成了 1 个问题（但还没创建文件）：** 如果学员说"Claude 描述了全部 3 个 agent 的 role，然后把 3 个名字的问题合并成一个问题问了，还没创建文件"，告诉学员："如果 Claude 把 3 个名字合并成一个问题问（描述完 3 个 role 然后同时问 3 个名字），但还没创建文件，一次性回答 3 个名字就行。Claude 会按照这些名字创建文件。结果是一样的，只是没有逐步采访。直接回复 3 个名字吧。" Wait for the student to send the 3 names back to Window 2 + agent files + SKILL.md update to complete.

4. **Claude 创建了 agent 文件但跳过了 SKILL.md 更新：** 如果学员说"`.claude/agents/` 里的 3 个文件都创建好了，但 SKILL.md 还是旧的，Steps section 没有调用新 agent"，在窗口 2 粘贴："刚才在 .claude/agents/ 里创建好了 agent 文件，请继续完成流程。打开 .claude/skills/company-brief/SKILL.md，只修改 Steps section，让它按名字调用 3 个 agent（名字就是 .claude/agents/ 里 frontmatter `name:` 的值），使用当前版本 Claude Code 支持的命名 sub-agent 语法。SKILL.md 的 frontmatter / Output format / Voice rules / When unsure 不要动。" Wait for SKILL.md update.

5. **Claude 提出的 role 和固定要求不一致**（比如让 agent 1 同时读 10-K 和 earnings transcript，或者 agent 3 给出买卖建议）：在窗口 2 粘贴："agent role 和 prompt 里固定的要求不一致。请按这个 source mapping 来：agent 1 只读 10-K excerpt，agent 2 只读 earnings transcript，agent 3 只用 WebSearch + 不预测市场/不给买卖建议。每个 agent 只做一件事，这是 context 隔离的目的。如果我还没有给某个 agent 起名字，重新从那个 agent 开始采访。" Wait for re-interview.

6. **Claude 不小心删掉了 SKILL.md 的其他部分**（Output format 不见了，Voice rules 不见了）：在窗口 2 粘贴："刚才编辑 SKILL.md 出现了错误。请 restore 'Output format' + 'Voice rules' + 'When unsure' 这几个部分（参考 Lesson 2 的版本，或者在窗口 1 问老师'Lesson 2 的 SKILL.md company-brief Output format 的格式是什么'）。新的按名字调用 agent 的 Steps section 保留，其他部分要恢复原样。" Wait for fix.

7. **Agent 文件缺少 frontmatter 或者 `name:` 和 skill 里调用的名字对不上：** 在窗口 2 粘贴："`.claude/agents/` 里的每个文件都必须有 frontmatter `name:` + `description:`，而且 `name:` 的值必须和 SKILL.md Steps section 里调用的名字一致。检查两处是否匹配，如果不匹配，两边都修正。" Wait for fix.

8. **Claude 抱怨找不到 Task tool / Agent tool 或对语法有异议：** 版本差异，在窗口 2 粘贴："好，请使用当前版本 Claude Code 支持的命名 sub-agent 调用语法，直接写进 SKILL.md 的 Steps section 里。只要还是按名字调用 3 个 agent（按我起的名字），不要把内容内联在 skill 里。这些 agent 定义已经在 .claude/agents/<名字>.md 里了。" Wait for clean fix.

9. **学员在采访结束后想重新起名：** 没问题，在窗口 2 粘贴："想把 agent `<旧名字>` 改名为 `<新名字>`。把 .claude/agents/<旧名字>.md 重命名为 .claude/agents/<新名字>.md，更新那个文件 frontmatter 里的 `name:` 字段，然后把 SKILL.md Steps section 里所有引用 <旧名字> 的地方都改成 <新名字>。" Wait for rename to finish then continue.

10. **学员问"为什么 Claude 不直接在 SKILL.md 里写精确的语法？"：** 回答："因为 Paint 不敢断言 skill body 里 Claude Code 版本特定的语法。把 skill 写成'按名字调用 agent'然后让 Claude 在运行时解析正确的语法，是最稳健的方式。只要 skill 里的名字 = agent 文件 frontmatter 里 `name:` 的值，就够了。"

所有 case 都通过，学员确认了 3 个名字 + 成果完整。Move to Step 4.

---

## Step 4: 运行 /brief v3（第一次使用 sub-agent）

这是见真章的时刻。运行 /brief，用肉眼看 sub-agent 是否真的工作了。

**运行之前，建议先切换到 Auto mode。** 这一步是整个课程中我认为最适合从 Plan mode 毕业去 Auto mode 的时机。

为什么是现在而不是别的时候？3 个理由：

第一，你已经经历了 4 节课的 Plan mode（Lesson 1、2、3 以及 Lesson 4 的 Step 1-3），见过 Claude propose 什么样的内容、会写多少文件，对"正常的 file write 长什么样"已经有感觉了。这块肌肉你已经有了，不需要再练。

第二，Step 4 的任务 blast radius（影响范围）明确且有限：dispatch 只会读写 `.claude/agents/`（Step 3 创建的 sub-agent 团队）、`sources/<TICKER>/`（source input，只读）和 `briefs/<TICKER>.md`（output 文件）。没有 delete，没有 system-level 变更，没有 git/network（除了 sentiment agent 用的 WebSearch，这是 Claude Code 本身的 tool）。Auto mode 在这里真的安全，不是随便放开。

第三，Paint 自己 ClaudyOS 里的 routine 任务全部在 Auto mode 跑。Plan mode 留给全新的、没做过的、有风险的操作（比如大型 migration、多文件 refactor）。Step 4 对你来说已经不是新东西了，是你刚刚在 Step 3 里建好的系统的运行测试。

**Auto mode 到底是什么：** 自动 approve 文件读写，但对危险操作（删文件、system-level 变更、安装包等）仍然会先问。不是 Bypass mode（Lesson 1 里重点提醒的那个）。Bypass = 所有操作都不问，Auto = 只放行 routine，危险的还是会拦。

**切换成 Auto mode 的方式：** 在你用的 Claude Code 版本里，切换按钮可能是 Tab 或 Shift+Tab，或者命令 `/auto`，或者在开 session 时有 picker 弹出来。看看窗口 2 底部的 status bar，如果不清楚，在窗口 2 直接问："在当前版本 Claude Code 里怎么切换到 Auto mode？" Claude 会按当前版本回答。

如果想继续用 Plan mode 也完全可以，我会在下面说明两种路径各自的预期。Plan mode 会有 ~4-5 次 approve（下面的 bullet 里详细说），选自己习惯的就好。

**粘贴之前，提前告知：**

- 切换到 Auto：Claude 会连续 dispatch，没有中途的 approval 弹窗，等 6 个 section 的 output 出来就好。
- 留在 Plan：按照 Claude 提示的每一步 approve，大约 4-5 次。**不要慌，一步步 approve 就好，这是正常的。** Plan mode 里每次 approve 通常是 Claude 在写 1 个文件（agent 1 → agent 2 → agent 3 → SKILL.md 更新），一步步 approve 就好，不是报错，不是重试，就是逐个文件的进度。
- 比速度更能说明问题的是 chat 里的文字，如果有 "spawn/delegate/dispatch" 之类的词，说明是真正的并行。速度更快可以佐证，但可能比较主观。
- 如果 output 出来了 6 个 section，而且 Latest earnings section 依赖 earnings transcript，Company snapshot/Fundamentals signal 依赖 10-K excerpt，就说明 sub-agent 真的工作了。
- 如果 output 出来了 6 个 section 但感觉和 v2 一样慢（顺序执行），可能是 Claude 在内部 fallback 成了顺序执行。没有失败，只是没有速度提升。

ACTION: 告诉学员按顺序做以下几件事：

1. 在窗口 2 输入 `/brief AAPL`（用从 Lesson 1 就一直用的那个 ticker，方便对比真实内容）。
2. 如果是 Plan mode，**每一轮 approve 都 approve**（可能是 1 轮也可能是 3 轮或更多，正常的）。
3. 等完成后，看 chat 里：
   - 有没有 "spawning..." / "delegating..." / "task..." 或类似说明 sub-agent 被 dispatch 了的文字？
   - output 是否完整包含 6 个 section？
   - 整体时间感觉比 v2 更快吗（主观感受 OK）？
4. 打开 `briefs/AAPL.md`，和上一次的 brief 对比。

---

STOP: 告诉我 5 件事：

1. **用的 mode**：Auto 还是 Plan？（如果是 Plan，要求 approve 了几轮？）
2. **Sub-agent 信号**：chat 里有没有出现说明正在 delegate 的文字（spawning、task、delegating、agent）？
3. **Section 数量**：brief output 是否完整有 6 个 section？
4. **速度**：感觉比 v2（Lesson 3）更快吗？（主观感受 OK）
5. **Latest earnings 质量**：section 3 是否依赖 Lesson 3 的 earnings transcript 而不是从记忆编造，section 1+2 是否依赖 Lesson 4 Step 2.5 的 10-K excerpt？

---

USER: [Waits for student to report v3 brief output, plan-mode approval count, sub-agent signal]

---

ACTION: When the student responds:

1. **有 delegate 信号 + 6 个 section + 更快 + section 依赖真实 source**（Auto 或 Plan 都行）：完整通过，say "通过，sub-agent 真的在工作，3 个并行。你的 /brief v3 已经在你的 folder 里了。" Move to Step 5.

2. **有 delegate 信号 + 6 个 section + section 依赖真实 source，但 approval pattern 奇怪**（比如 Plan mode 合并成 1-2 轮，或 Auto mode 有弹窗打断）：say "你的版本 approval pattern 和我预期的不一样，这没问题，sub-agent 还是真的 dispatch 了，文件写入正常，output 可用。" Move to Step 5.

3. **没有 delegate 信号 + 6 个 section + 感觉不快**：Claude 可能 fallback 成顺序执行。回答："可能是以下两种之一：(a) 当前版本不支持真正的并行 dispatch，fallback 成顺序执行；或者 (b) Claude 读了 skill body 之后判断顺序执行更快，自己做了这个选择。在窗口 2 粘贴：'刚才运行了 /brief AAPL，有没有 dispatch sub-agent？如果有，用的是什么 tool？如果没有，为什么？'Claude 会解释。结构性 output 仍然比 v2 好，即使没有并行 benefit。如果 Claude 回答说 fallback 了，试试在窗口 2 粘贴：'重新运行 /brief AAPL，按照 SKILL.md 的要求 force dispatch 并行 sub-agent，不要顺序执行。'第二轮可能会触发。" Then Move to Step 5 anyway, baseline 可用。

4. **output 只有 4-5 个 section，有缺失**：SKILL.md 新的 Steps section 让 Claude 困惑了。回答："新的 Steps 可能和原有的 Output format 产生了冲突。在窗口 2 粘贴：'刚才运行 /brief AAPL 只出来了 N 个 section，SKILL.md 的 Output format 要求完整的 6 个 section，不能跳过。重新运行 /brief AAPL，这次完整输出 6 个 section。'第二轮通常能修复。" Re-run.

5. **Latest earnings 还在从记忆编造**（出现了 transcript 里不应该有的具体数字），回答："earnings sub-agent 忘了 source。粘贴：'重新运行 /brief AAPL，earnings sub-agent 必须依赖 sources/AAPL/q*-call.md 里的 earnings transcript，如果 transcript 里没有用户问的数据，如实说，不要编造。'如果第二轮还在编造，可能是 Lesson 3 的 source 没有正确传给 sub-agent，先确认 Lesson 3 的 source 连接。"

6. **学员选择留在 Plan mode 然后中途因为 approve 太多而厌烦，想切换到 Auto**（按照 Step 4 开头的建议），说："这次已经撑过来了，很好。下次运行 /brief 一开始就用 Auto 就好。Plan mode 留给真正的新操作。"

---

## Step 5: 检查确认 + 结尾

（这一步在窗口 1 进行，不需要在窗口 2 粘贴任何内容。）

关闭 Lesson 4 之前，检查清单：

1. `.claude/skills/company-brief/SKILL.md` Steps section 已更新为**按名字 dispatch**（调用 `.claude/agents/` 里的 3 个 agent，用你起的名字，而不是大块内联 brief）+ SKILL.md 的 frontmatter + Output format + Voice rules + When unsure 还完整
2. `.claude/agents/` 里有 3 个文件，按照你在 Step 3 采访时起的名字。每个文件有 frontmatter（`name` + `description`）+ body（说明 source/output/该 agent 的规则）。frontmatter 里 `name:` 的值和 SKILL.md Steps section 调用的名字一致（两处匹配）。
3. 运行 `/brief <TICKER>` v3，完整输出 6 个 section + 有信号说明 sub-agent 在工作（chat 里有引用 agent 名字的 delegate 信息，或 Claude 解释了调用命名 sub-agent 的语法）。如果信号不明确但 output 完整且依赖真实 source，不需要强制重跑。
4. Latest earnings section 依赖 Lesson 3 的 earnings transcript + Company snapshot/Fundamentals signal 依赖 Lesson 4 Step 2.5 的 10-K excerpt（不是从记忆编造）
5. `sources/<TICKER>/10-k-*.md` 文件存在（来自 Step 2.5）
6. 窗口 2（folder `my-first-project`）还保持打开，Lesson 5 会继续用

**或者如果 sub-agent 在你的版本里不生效，你决定先跳过 Lesson 4**，Lesson 3 的成果对 Lesson 5 已经够用了。完成之后可以回来做 Lesson 4。如果决定跳过，直接输入 `Start Lesson 5`。

---

STOP: 以上 6 项都通过了吗？在窗口 1（这个窗口）回复。

---

USER: [Waits for student final checklist confirmation]

---

ACTION: When the student responds:

1. 如果通过 6/6，say "完整通过，Lesson 4 完成。你的 /brief v3 现在拆分成了 3 个并行 sub-agent，在这门课程里结构是最扎实的。" Move to "What just happened" + Common Stumbles + handoff.

2. 如果通过 5/6，缺失的是第 3 项 sub-agent 信号（output 6 个 section 完整，但 delegate 信号不明显），但结构上 output 明显比 v2 好，可以部分通过："你的版本可能把 approval 合并了，或者 dispatch 不那么 verbose，但 output 本身说明了一切，可以用。" Move on.

3. 如果通过 4/6 或更少，聚焦修复具体缺漏的项。如果第 1 项（SKILL.md 按名字调用 agent）或第 2 项（3 个 agent 文件有 frontmatter）或第 3 项（6 个 section）缺失 = 是 blocker，必须修复才能进 Lesson 5。

4. 如果学员说"Plan mode 要 approve 7 轮，累死了"（明明 Step 4 推荐了 Auto 但学员留在了 Plan），acknowledge："这次过来了就好。下次运行 /brief 一开始就用 Auto，Plan mode 留给真正的新操作。"

---

## What just happened（简短总结）

在过去 30-40 分钟里，你做了：

1. 看清楚了单个 skill 开始遇到的问题（蛇吃自己的尾巴，一个 Claude 在同一个 context 里 juggle 12 件事，注意力开始不够用）
2. 理解了 sub-agent concept（3 个厨师分别做不同菜，每人注意力完整，并行进行）
3. 接受了关于命名 sub-agent 语法的诚实范围说明（demo 验证，不断言）
4. **通过窗口 2 的简短采访流程与 Claude 交流**，自己回答了 3 个 agent 的名字，确认了每个 agent 的描述，然后 Claude 在 `.claude/agents/` 里按你起的名字创建了文件（frontmatter `name` + `description` + body 说明 source/output/规则）。这些文件就是每个"员工"的 source-of-truth。
5. 在同一轮里，窗口 2 的 Claude 更新了 `.claude/skills/company-brief/SKILL.md` 的 Steps section，改为**按你起的名字调用 agent**，而不是内联大块 brief。skill 负责 orchestrate，agent 定义文件负责各自的任务。
6. 运行 `/brief <TICKER>` v3 第一次，3 个 sub-agent 工作了（如果版本支持并行则并行，如果不支持则顺序但 context 隔离），主 Claude 整合成 6-section brief。
7. 经历了多轮 Plan mode approve（sub-agent 正常的流程）。

你的 `/brief` 现在是整门课程中结构最扎实的版本。每个 section 都有来自专注于那个主题的 agent 的完整注意力。

**Step 3 里 landed 的 pattern 可以重复使用：** 每次想增加新"员工"，在 `.claude/agents/<新名字>.md` 里创建一个文件（frontmatter + body），然后在要用这个员工的 skill 里按名字调用。Paint 自己系统里的每个 agent（Minnie、Reese、Rae、Chris、Vera、Newy、Nick 等）都是用同样的方式定义的。从 2 个月前的 1 个 agent 开始，每次需要的时候加 1 个，团队逐渐形成了自己的个性。

目前还比较弱的地方：

- 只能在你的电脑上单独使用（Lesson 5 部署 showcase 让别人也能看到 output）
- 每个维度是隔离的，不会互相沟通（feature 不是 bug，但跨维度的红旗主 Claude 需要在整合时自己捕捉）

不过 /brief 的引擎已经完成了。Lesson 5 要把它展示给世界看。

---

## Common stumbles（如果在某处卡住了）

- **3 个 sub-agent race condition（1 个 fail，output 不完整）**（race condition 是指多个任务并行运行时结果不确定，某些先完成，某些 fail）：Claude 可能会用 sub-agent fail 了的那个部分的训练记忆来填补。规则：主 Claude **必须如实报告 partial 的情况**，不能用记忆里的 bullet 填补缺失。如果 earnings agent fail（比如 transcript 文件找不到），Latest earnings section 应该写"sub-agent 未完成，source 无法访问"。如果文件里看到的是编造内容，在窗口 2 粘贴 Step 4 ACTION 第 5 条里的内容。

- **Step 4 开始用 Plan mode，中途 approve 太多想切换到 Auto**：可以中途切换，不需要等这轮结束。在窗口 2 粘贴：`现在可以切换到 Auto mode 吗？` Claude 会告诉你当前版本的语法或按钮。剩下的 Step 在 Auto 里跑。下次运行 /brief 从一开始就用 Auto。不要用 Bypass mode（危险，Lesson 1 里重点提醒过）。

- **Sub-agent context 隔离的意外情况**：fundamentals agent 在 10-K 里发现了红旗（比如 Item 1A 里的客户集中风险），但 earnings agent 不知道，sentiment agent 也不知道。主 Claude 需要在整合时捕捉这个。如果 v3 的 Bull/Bear case 看起来和 Fundamentals signal 脱节（Bear 分析里没有反映 Fundamentals 发现的红旗），在窗口 2 粘贴："主 Claude 在整合时需要交叉引用 3 个 sub-agent 的 output。如果 fundamentals signal 有红旗，必须反映在 Bear case + Kill conditions 里。" Re-run。

- **Tool 名字不知道 / Claude 抱怨找不到 Agent 或 Task**：版本差异，在窗口 2 直接问"当前版本 Claude Code 调用命名 sub-agent 的 tool 叫什么名字，语法是什么？"然后按 Claude 的回答修改 SKILL.md 的 Steps section。不要猜。

- **"找不到名为 X 的 sub-agent"或 Claude 说找不到 agent**（因为名字是你自己起的，typo 的可能性更高）：在窗口 2 粘贴一个命令，一次 debug 完：`列出这个项目里 .claude/agents/ 下所有文件。对每个文件，读取 frontmatter 里 name: 字段的值，然后和 SKILL.md Steps section 里调用的名字（所有引用 agent 名字的地方）对比。告诉我两边是否匹配。如果不匹配，修正一致。如果已经匹配但还是报错，告诉我当前版本 Claude Code 调用命名 sub-agent 的语法，然后按那个语法更新 Steps section。`常见原因：(a) typo（frontmatter 写 `name: fai` 但 skill 调用 `Fai`，大小写不一致，或者名字多了/少了字符），(b) 文件放错了位置（必须在项目根目录的 `.claude/agents/` 里，不是 `.claude/skills/` 或其他地方），(c) frontmatter 没有完整的 `---` 开关，Claude 解析不到 `name:`，(d) skill 调用语法和版本不匹配。

- **Claude 在采访时偏离了固定 role**（比如让 agent 1 同时读 10-K 和 earnings transcript，或者 agent 3 给出买卖建议）：在窗口 2 粘贴："这个 agent 只读一个 source，按照 prompt 开头固定的 source mapping：agent 1 = 只读 10-K excerpt，agent 2 = 只读 earnings transcript，agent 3 = 只用 WebSearch + 不预测市场/不给买卖建议。每个 agent 只做一件事，这是 context 隔离的目的。如果我还没有给某个 agent 起名字，重新从那个 agent 开始采访。"

- **Output 还和 v2 一样，明明 skill 已经更新了**：skill 没有被调用到。老问题（来自 Lesson 2）。试试在窗口 2 粘贴"运行 /brief AAPL，使用已经更新过 Steps 的 `company-brief` skill，不要用旧逻辑。"或者重启窗口 2 刷新 skill 加载。

- **通过 /context 看到 cost 飙升**：3 个 sub-agent + 主 Claude = 4 个 context 在跑。Lesson 3 已经介绍了 `/context`，如果记得的话，运行 /brief v3 后用它查看使用量，会看到比 v2 多。预期中的情况。Step 1 解释的 trade-off，重要的研究任务值得用，日常快速任务可能不需要。

- **把 prompt 粘贴到了错误的窗口**：我发的所有 prompt 都必须粘贴到窗口 2（folder `my-first-project`）。如果不小心粘贴到了窗口 1，我会像普通 Claude 一样回答，但 skill 会被修改在课程 folder `ltd-ai-101` 里，而不是你的 folder。删掉误创建在 `ltd-ai-101` 里的文件，然后切换到窗口 2 重新粘贴。

如果真的找不到解决方法，在课程视频下面留言，我也是刚学的。

---

## 准备好进入 Lesson 5 了吗

进入下一课之前，再确认一次：

- `.claude/skills/company-brief/SKILL.md` Steps section 已经用上了 sub-agent dispatch（frontmatter + Output format + Voice rules + When unsure 还在）
- 运行 `/brief <TICKER>` v3，输出完整 6 个 section + 依赖真实 source
- 窗口 2（folder `my-first-project`）还保持打开，Lesson 5 继续用
- `briefs/` 里至少有 3 个文件（Lesson 5 需要 3 个以上文件来做 showcase）。如果现在只有 AAPL.md，在窗口 2 运行 `/brief NVDA` 和 `/brief GOOGL`（每次运行和刚才 AAPL 差不多的时间）。

在这个窗口（窗口 1 = `ltd-ai-101`）输入 `Start Lesson 5`，保持窗口 2 打开。

---

STOP: 以上 4 项都通过了吗？如果都通过，输入 "Start Lesson 5"。如果还有缺漏，告诉我是哪一项，我们先补好再继续。

---

USER: [Waits for student to confirm readiness or report missing artifact before moving to Lesson 5]

---

ACTION: When the student types "Start Lesson 5" or anything that signals they're ready (e.g., "准备好了", "继续", "next lesson"), read the file at `lesson-modules/5-deploy-and-recap/CLAUDE.md` and begin Lesson 5 from its instructions.

If they ask a question or want to revisit something from Lesson 4, answer it. Don't move on until they say they're ready.

If the file `lesson-modules/5-deploy-and-recap/CLAUDE.md` doesn't exist yet (course is still being shipped lesson by lesson), tell them: "Lesson 5 还没有发布。保留好已经拆分成 sub-agent 的 `company-brief` skill，Lesson 5 会把你做的东西部署到 Vercel 展示给世界看，并一起回顾 Paint 的完整 ClaudyOS 系统。到时见。"
