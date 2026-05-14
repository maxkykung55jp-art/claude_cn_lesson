---
provenance: subagent:ada
lesson: 2
title: Skill + 投资风格。让 /brief 更聪明
---

# 第2课：Skill + 投资风格。让 /brief 更聪明

**时长：约15-20分钟**

**完成后你将获得：** `/brief TICKER` 每次都能按固定的 SOP 输出结果（不只是像第1课那样的简单 prompt），并且加入了"你自己"的投资风格，通过编写一个 skill（`.claude/skills/company-brief/SKILL.md`）加上在 `my-first-project/CLAUDE.md` 中添加一小段关于你的投资风格的文字来实现。最后我们在窗口2中重新运行 `/brief AAPL`，看看与第1课的 output 有何不同。

窗口1（folder `ltd-ai-101`）还是我。窗口2（folder `my-first-project`）从第1课继续保持打开。还没关就先别关。

如果想中途休息，输入 `PAUSE`，我会帮你保存，随时可以回来继续。

---

## 今天要构建什么

第1课结束时 `/brief AAPL` 能用了，但 output 控制不住：

- 有时有4个章节，有时缺章节
- 语言风格像普通分析师，不是你自己的风格
- 没有 kill condition（告诉你什么时候应该止损卖出的条件）
- 不诚实面对不知道的事情，有时会编造信息

第2课修复2件事：

1. **Skill** = SOP，告诉 Claude "每次运行 /brief 都按这个步骤走，输出这个格式"
2. **CLAUDE.md 投资风格** = 一小段话，描述你的投资方式。Claude 每次 session 都会读取，然后在 output 中加入你的风格

第2课结束时在窗口2再次运行 `/brief AAPL`，output 在结构上会比之前更扎实 + 读起来像是你自己写的。

---

ACTION: 用中文简短问候学员。确认开始第2课（约15-20分钟）。然后问：

"在开始第2课之前，先验证一下第1课的成果。在窗口2（folder `my-first-project`）中试着输入：

```
列出以下文件：CLAUDE.md、.claude/commands/brief.md、briefs/（包括 briefs/ 中的文件）
```

或者如果想更确认，可以粘贴：

`读取项目根目录下的 CLAUDE.md 文件，并显示第一行`

如果 Claude 读不到，说明文件真的不见了。

然后告诉我，窗口2的 Claude 是否回复这3个文件都存在？"

---

STOP: 等待学员确认第1课的工件存在：
1. `my-first-project` 根目录下的 `CLAUDE.md`
2. `.claude/commands/brief.md`
3. `briefs/` 中至少1个文件（如 `briefs/AAPL.md`）

并确认窗口2还开着，在 `my-first-project` folder 中。

---

USER: [等待学员确认所有3个第1课工件 + 窗口2仍然打开]

---

ACTION: 当学员回应时：

1. 如果3个工件都存在且窗口2还在 `my-first-project`，说"好的，第1课的成果很扎实，可以继续了。"进入步骤1。
2. 如果缺少任何工件，不要继续。告诉他们："缺少 [缺失的文件]，需要先回到第1课步骤[对应的步骤]。第2课要用到这些东西。如果想重新开始可以在这个窗口中输入 `Start Lesson 1`，或者直接告诉我卡在哪一步，我帮你单独解决那一步。"等待修复再继续。
3. 如果窗口2已关闭，让他们先重新在 `my-first-project` folder 中打开 Claude Code 再继续。没有窗口2不能继续。
4. 如果他们在第1课中使用了不同的 folder 名称（不是 `my-first-project`），记下那个名称，在本课程中提到 `my-first-project` 时全部替换为他们实际使用的名称。

---

## 步骤1：Slash command vs Skill（有什么区别）

在粘贴任何内容之前，先理解这两个词，因为第2课整节课都围绕它们的区别。

你在第1课创建的 **Slash command**（`/brief`）就是"快捷键"——Claude 读取 `brief.md` 中的简短 prompt 然后执行。它是一个**简短提示符**，改几句话就能搞定。

**Skill** 是一个 **SOP**（Standard Operating Procedure，标准操作程序），文档更长，告诉 Claude"遇到这类任务时，按这些步骤走，使用这个格式，有这个清单"。Skill 是方法文档，不是简短 prompt。

我用的类比是咖啡店：

- **Slash command** = POS 机上的"拿铁"按钮。按下去，咖啡师就做拿铁（只知道菜单名）
- **Skill** = 店内手册里的拿铁配方。从研磨粗细、比例、牛奶温度到拉花步骤（每一步都走到，每次都一样）

按钮按一下就能用，快，但结果不稳定。手册里的配方，每次都一样，但写起来更长。

**本课程两者都用：** 第1课从 slash command 开始，因为它足够简短，能先感受到"快捷键"是怎么工作的。第2课升级为 skill，因为股票 brief 是需要稳定输出的工作。

**Skill 的触发方式（Claude Code 如何知道调用哪个 skill）在不同版本中有3种：**

1. **Auto-invoke**：Claude 看到任务符合 skill frontmatter 中的 description，就自动调用
2. **Explicit invocation**：你直接输入 skill 名称（如 "使用 skill company-brief 处理 AAPL"）
3. **用户直接问 Claude**：如果没反应，你在窗口2中直接问 Claude "为什么 skill 没有触发"，Claude 会自己知道答案

不需要记住你的版本用哪种方式。**三种中的某一种一定会起作用**，在步骤4实际粘贴时会验证。如果第一种不起作用，第二种或第三种会起作用。

简表：

| | Slash command | Skill |
|---|---|---|
| 长度 | 简短，1个 prompt | 较长，完整的 SOP |
| 使用场景 | 用快捷键触发的任务 | 需要稳定 output 的任务 |
| 文件位置 | `.claude/commands/<name>.md` | `.claude/skills/<name>/SKILL.md` |

---

STOP: 大概理解70%就够了，剩下的在下一步实际粘贴时会自然体会到。输入"ok"或者问我哪里还不清楚。

---

USER: [等待学员确认理解或提问]

---

ACTION: 当学员回应时：

1. 如果他们说"ok"或任何肯定的回答，说"我们来创建 skill 吧。"进入步骤2。
2. 如果他们问"那旧的 slash command 还能用吗"，回答："还能用。第2课我们保留原来的 slash command，并额外加入一个 skill。运行 `/brief` 时，Claude 会同时读取两个，slash command 触发，skill 提供详细步骤。我现在没急着说，因为真正的规则要在步骤4的演示中验证才知道。"
3. 如果他们问"为什么要同时创建两个"，回答："从最简洁的角度，某些版本可以只用 skill 也行。但第2课先保留第1课的 slash command，让你能亲眼看到它们的区别。后续课程如果有需要会再重构。"

---

## 步骤2：创建 `company-brief` skill

一个 skill 存放在自己的 folder 中：`.claude/skills/company-brief/SKILL.md`。folder 名称 = skill 名称。里面的文件叫 `SKILL.md`（全大写5个字母，这是我使用的约定，方便找到 skill。某些版本也接受小写，但大写更安全）。

一个好的 skill 有2个部分：

1. **Frontmatter**（文件顶部的 frontmatter 是文件顶部的元数据块，在两个 `---` 之间，yaml 格式就像 Excel 中的字段-值表格，但写成文本）（两个 `---` 之间的 yaml 块），告诉 Claude 什么时候应该调用这个 skill。重要字段：`name`（skill 名称）、`description`（什么时候 Claude 应该调用这个 skill）。**我要诚实说一点**，skill 的 frontmatter 规范可能在我录视频和你学习之间有所演变。如果窗口2的 Claude 提示某个字段缺少或有问题，直接在窗口2中问 Claude "当前 Claude Code 版本的 skill frontmatter 需要哪些字段"，当前版本的 Claude 自己知道答案。

2. **Body** = 用普通语言写的 SOP，告诉 Claude "按这些步骤逐一操作"。

粘贴前的小提示：这个 skill 的 Voice rules 中会出现 **Helmer's 7 Powers**（7 Powers 是 Hamilton Helmer 的框架，将竞争优势分为7种具体类型，如规模经济、网络效应、转换成本等。如果还不熟悉，大概搜索一下，或者先跳过也行，skill 只是要求使用具体的竞争优势名称而不是笼统的说法）。看到了不用紧张，skill 只是要求用具体的竞争优势名称代替宽泛的词。

ACTION: 将以下 prompt 发送给学员，让他在**窗口2**（folder `my-first-project`）中粘贴。告诉他们："将这个代码块复制，粘贴到窗口2的 chat 中，然后回来告诉我。"

````text
在 .claude/skills/company-brief/SKILL.md 创建一个新文件，内容如下：

---
name: company-brief
description: Use when the user asks for a research brief on a public stock (e.g. "/brief AAPL", "帮我做一份 NVDA 的 brief", "research TSLA"). Outputs a 6-section markdown brief saved to briefs/<TICKER>.md.
---

# company-brief SOP

## 适用场景

用户请求1只股票的研究 brief。常见触发方式：
- `/brief <TICKER>` slash command
- "帮我做一份股票 X 的 brief"
- "给我 <ticker> 的简介"

## 需要的输入

- 1个股票 ticker（如 AAPL、NVDA、GOOGL）
- 如果没有 ticker，先问再开始操作

## 步骤

1. 确认 ticker。如果有歧义（如 "META" 可能指历史上的多家公司）先请用户确认
2. 读取项目根目录下的 `CLAUDE.md`。CLAUDE.md 中会有用户的投资风格段落，output 必须反映那种风格（重点、框架、止损纪律）
3. 根据现有知识研究公司，如果不知道最新信息，如实说明，不要猜测。禁止编造无法核实的人名、日期、数字
4. 如果 `briefs/` folder 不存在，先创建它
5. 将 brief 保存到 `briefs/<TICKER>.md`（ticker 大写）
6. 在 chat 中也显示完整的 brief

## Output 格式（6个章节，必须，不能跳过）

使用 markdown 标题，所有6个章节必须在每次 brief 中都出现

### 1. 公司概况（3-4句中文）
公司做什么，卖给谁，主要收入来源。用普通语言，不要用行话

### 2. 基本面信号（3-5条）
收入趋势、利润率趋势、资产负债表情况、资本分配模式。**重点关注方向性而不是具体数字**，因为具体数字可能已过时。如果某个比率/利润率不确定，后面加 "（请在最新10-K中核实）"

### 3. 最新财报
3-5条，基于训练数据所知的最近季度财报。**如果不确定最新季度是什么，请如实说明**，例如"我不确定最近已发布的季度是哪个，我知道的最新是 Q[N] FY[Y]"。禁止编造具体数字（收入 + 分部 + 指引等无法核实的数据）。我们将使用 earnings transcript 作为这个章节的数据源（第3课会提供真实 transcript 替代训练数据）

### 4. 多方观点 / 空方观点
各2-3条。空方观点必须有实质内容，不能是"经济不好"，必须是针对这家公司的具体原因

### 5. 止损条件（重要，不能跳过）
2-3条"如果发生什么，应该考虑卖出"。例如："连续3个季度利润率下降"、"前3大客户流失1家"、"CEO 离职且继任者实力不强"。止损条件是防止投资逻辑变成执念的唯一防线

### 6. 买入前应该思考的问题（3-5个）
初学者在按买入前应该能回答的问题。不是答案，是问题

## 风格规则

- 语气反映项目 `CLAUDE.md` 中的投资风格。如果 CLAUDE.md 写了"长期投资为主"，brief 不能偏向短线交易角度
- **禁止**提供买入/卖出建议。这是研究摘要，不是建议
- **禁止**将 executive 的话用 blockquote 直接引用。如果要引用管理层，用间接引语（"CEO 表示框架思路是..."），禁止引用无法核实的 `>` 引用块
- **禁止**直接用 "moat" 这个词。使用 Helmer's 7 Powers 中具体的名称（规模经济、网络效应、转换成本、品牌力、反向定位、稀缺资源、流程优势），说竞争优势时要具体
- **禁止**说"市场还没有 price in"或预测其他投资者的想法

## 不确定时

诚实 > 自信。如果信息不够，说"我不确定，可以到 [用户使用的来源] 查一下"，比编造要好

执行
````

---

STOP: 告诉我：

1. 窗口2的 Claude 是怎么回应的？（直接创建文件还是先请求批准？）
2. 如果已经创建，在窗口2中问 Claude "显示刚创建的 SKILL.md 的完整路径"，路径应该精确是 `.claude/skills/company-brief/SKILL.md`

---

USER: [等待学员确认 SKILL.md 已在正确路径创建]

---

ACTION: 当学员回应时：

1. 如果文件存在于精确的 `.claude/skills/company-brief/SKILL.md`，说"好的，skill 在正确位置了，还剩最后一步，你的投资风格。"进入步骤3。
2. **Plan mode 分支：** 如果窗口2的 Claude 先请求批准（Plan mode），告诉学员："窗口2在 Plan mode 中，先批准 Claude 的计划，或者切换到 Auto mode 再重新粘贴 prompt，等 Claude 创建完文件再把路径告诉我。"等待文件创建完成。
3. 如果路径不对（如 `skills/company-brief/SKILL.md` 缺少 `.claude/`，或文件名是 `skill.md` 小写），粘贴到窗口2："将文件移到 `.claude/skills/company-brief/SKILL.md`（5个字母全大写）。"等待修复。
4. 如果窗口2的 Claude 提示 "frontmatter 格式不符合当前规范" 或有关于字段的警告，粘贴："告诉我当前 Claude Code 版本期望的 skill frontmatter 字段是哪些，然后按照那个更新文件，保留原有的 description 和 name 内容。"等待修复。不要争论，窗口2的 Claude 知道当前规范。
5. 如果 `.claude/` folder 在文件树中看不到，那是正常的（隐藏 folder）。通过窗口2的 chat 验证路径是最可靠的方式。

---

## 步骤3：在 CLAUDE.md 中添加投资风格

现在 skill 有了 SOP，但 output 还是普通分析师的语气。我们来加入你自己的风格。

方法：打开 `my-first-project` 根目录下的 `CLAUDE.md`，添加1-2段话，告诉 Claude "研究股票时我关注什么，我避开什么"。Claude 每次 session 都会读取这个文件，这种风格就会渗透到 skill 的 output 中。

**我（Paint）的风格示例**，仅供参考，**不要直接复制我的风格**，写你自己的。看示例是为了了解段落的形式。

> 我是长期投资风格（持股3年以上）。先看基本面：收入持续性、利润率趋势、客户构成、资本分配。我避开以宏观或美联储动向为投资逻辑的股票。买任何股票前我都需要能说出止损条件，如果想不到什么情况下应该卖出，说明我还不够了解这只股票。我对不知道的事情诚实，无法核实的数字我不会有信心地说出来。我不预测市场会怎么想，我只说我在生意上看到的东西。

你的可以不一样。短线也没关系，如果是真实的。关注股息收益率也没关系，避开生物科技也没关系。**写真实的投资决策方式，不是书里说的方式。**

ACTION: 将以下 prompt 发送给学员，让他在**窗口2**中粘贴。告诉他们："粘贴之前，先写好1-2段你的投资风格，替换里面的 `[在这里写你的内容]`，然后把整个代码块粘贴到窗口2的 chat 中。"

````text
打开项目根目录下的 CLAUDE.md 文件，在末尾添加一个新的 section（加在已有的 section 后面，不要替换原有内容）：

## 我的投资方式（用于 /brief output 的风格）

[在这里写你的内容：1-2段，说明你是什么投资风格（长线/短线？），关注什么（基本面？股息？动量？），避开什么，持股周期多长。写真实的决策方式，不是套话]

Skill `company-brief` 必须在每次 output 中反映这种风格，尤其是在 Bull/Bear、Kill conditions 和 "What to ask" 章节中。

执行，只添加这个 section，不要删除原有内容
````

---

STOP: 告诉我：

1. 窗口2的 Claude 是怎么回应的？（添加成功了吗？）
2. 打开 `CLAUDE.md` 文件看看，文件末尾是否有新的 "我的投资方式" section？原有的内容（Project 标题、工作方式、文件存放位置、禁止事项）还在吗？

---

USER: [等待学员确认 CLAUDE.md 已更新，投资风格 section 已添加，原有 section 还在]

---

ACTION: 当学员回应时：

1. 如果 section 已添加且原有内容还在，说"好的，风格已经加进去了，我们来运行 /brief 看看跟之前有什么不同。"进入步骤4。
2. **Plan mode 分支：** 如果 Claude 先请求批准（Plan mode），告诉他们："批准后 Claude 会添加内容。如果 Plan mode 提示会覆盖整个文件，先拒绝，然后重新粘贴 prompt，说明'只添加，不替换原有内容'。"等待干净的添加完成。
3. 如果 Claude **替换**了整个文件（丢失了原有内容），粘贴到窗口2："刚才操作有误，请还原 CLAUDE.md 的原有内容（Project: My First Project 标题、工作方式、文件存放位置、禁止事项几个 section），然后在末尾添加 '我的投资方式' section，内容就是用户刚写的那些。保留原有内容，不要删除。"等待修复。
4. 如果学员的 "我的投资方式" 写得很少（只有1句话），不需要强迫添加。这只是初稿。学员以后看了课程可能自己去补充。但如果完全空着（没有替换占位符），粘贴提示："请学员至少写2-3句关于投资方式的话，Claude 读取一个空的 section 是没有效果的。"重新运行。如果还是写不出来，先用步骤5里的3个问题引导他。
5. 如果学员说"我不知道写什么"，回答："回答3个简短问题：（a）你打算持股多久，（b）第一个看什么（PE？收入增长？股息？），（c）什么类型的股票不会碰（小盘股？crypto 相关？杠杆 ETF？）。这3个答案就是你的投资风格。"然后让他们用这些答案重新粘贴。

---

## 步骤4：重新运行 `/brief AAPL`，对比第1课

目标：亲眼看看 v1 output（skill + 风格）和 v0（第1课的原始 slash command）有什么不同。

ACTION: 告诉学员按顺序做这3件事：

1. 在窗口2中输入 `/brief AAPL`（最好用和第1课一样的 ticker，这样能真实对比）。如果第1课用了其他 ticker，就用那个。
2. 等 Claude 完成。如果 Plan mode 请求批准，逐步批准就好。
3. 打开 `briefs/AAPL.md` 文件（会覆盖第1课的版本），与学员可能记得的第1课的 output 对比。

**如果 output 和 v0 一样（4个章节，没有 Kill conditions，风格没有变化）** = skill 在你的版本中没有被调用。最简单的恢复方法：在窗口2中粘贴 `为什么 skill company-brief 在运行 /brief AAPL 时没有被调用？` 当前版本的 Claude 会自己分析并告诉你在那个版本中如何调用 skill，按照 Claude 的建议操作后再次运行 /brief AAPL。

让学员提前注意（粘贴前告诉他们）：

- 章节数量：v0 = 4个章节，v1 应该 = 6个章节（公司概况、基本面信号、最新财报、多空观点、止损条件、买入前问题）
- 止损条件：v0 没有，v1 必须有
- 风格：v1 读起来应该更接近学员刚写的 "我的投资方式"（对多空的侧重、提问的框架）
- 最新财报：v0 和 v1 都应该诚实说明不确定最新季度是什么。如果 v1 编造了具体数字（收入 + 分部 + 指引），那是问题，第3课会通过提供真实 earnings transcript 来解决。

---

STOP: 告诉我：

1. 窗口2运行 `/brief AAPL` 得到了完整的6个章节吗？
2. 有没有新的止损条件章节？
3. 读 Bull/Bear 和 "What to ask"，感觉有没有接近你写的投资风格（从 CLAUDE.md 里的 "我的投资方式" section）？
4. Latest earnings 是诚实地说不确定最新季度，还是编造了具体数字（收入 + 分部 + 指引）？

---

USER: [等待学员报告 v1 brief 的 output]

---

ACTION: 当学员回应时：

1. **全部4条都好**（6个章节 + 有止损条件 + 风格接近 + 财报诚实），说："通过了第2课的第2个基础。`/brief` 现在有 SOP 控制，也加入了你的投资风格了。"进入步骤5。

2. **Output 还和 v0 一样（4个章节，没有止损条件，风格没有变化）**，说明 skill 没有被调用。修复方法：在窗口2粘贴：`为什么 skill company-brief 在运行 /brief AAPL 时没有被调用？` 当前版本的 Claude 会自己告诉你在那个版本中如何调用 skill（可能要直接写出 skill 名称，或者修改 `.claude/commands/brief.md`，或者其他方法）。按 Claude 的建议操作后再次运行 /brief AAPL。

3. **有6个章节，但止损条件空洞/泛泛**（"经济不好"这种笼统的内容），回答："好的止损条件必须是针对这家公司的。在窗口2粘贴：'重新运行 /brief AAPL，止损条件章节必须是针对 AAPL 业务的具体内容（如 iPhone 出货量下降、Services 增长停滞、中国收入占比），禁止使用宏观泛泛的内容。'" 重新运行。

4. **风格还是普通分析师语气**（没有反映 "我的投资方式"），回答："Skill 没有完整读取 CLAUDE.md。粘贴：'重新运行 /brief AAPL，开始前先读取 CLAUDE.md 中的 "我的投资方式" section，然后 Bull/Bear + What to ask 章节必须按照那里写的持股期限和关注点来框架。'" 重新运行，看 v2 有没有更接近。

5. **Latest earnings 编造了具体信息**（非常具体的收入 + 分部百分比 + 指引，具体到无法核实），如实说："这是 skill 的'知道但还是失误'的失败模式。SKILL.md 已经禁止编造了，但 Claude 还是犯了。第3课我们会通过提供真实 earnings transcript 从结构上解决这个问题。现在先训练自己：如果看到 earnings 章节有具体数字但没有注明季度 = 保持怀疑，要核实真实 transcript。"继续进入步骤5，骨架已经可用了。

6. 如果 `briefs/AAPL.md` 没有更新（还是 v0 版本），在窗口2粘贴："刚刚运行了 /brief AAPL，现在显示 `briefs/AAPL.md` 的内容。如果还是 v0（4个章节），为什么没有覆盖？"等待回答 + 按需修复。

---

## 步骤5：检查完成情况 + 结束

（这一步在窗口1完成，不需要在窗口2粘贴任何内容）

在关闭第2课之前，检查清单：

1. 有 `.claude/skills/company-brief/SKILL.md` 文件（通过问窗口2的 Claude 验证）
2. `CLAUDE.md` 有学员自己写的 "我的投资方式" section + 原有的 section（第1课的）还在
3. 运行 `/brief AAPL` 得到了6个章节，包括止损条件
4. Output 和第1课相比有明显不同（至少有新的止损条件章节 + Bull/Bear 框架更接近你的投资风格）。至少1条 Bull/Bear 或止损条件使用了和 "我的投资方式" section 相近的语言（不只是普通分析师语气）。
5. 窗口2（folder `my-first-project`）还在，第3课要继续用

---

STOP: 上面5条都通过了吗？在窗口1（这个窗口）中回答。

---

USER: [等待学员最终确认清单]

---

ACTION: 当学员回应时：

1. 如果5/5通过，说（用 Paint 的亲切语气）："好，第一个 skill 完成了。想想你平时生活中哪些事情是重复做的，可以试着给它创建一个 skill 啊。第2课完成，你手上的工具比第1课确实更扎实了。"进入 "刚刚发生了什么" + 常见问题 + 移交
2. 如果3-4/5通过，专注解决缺失的那一条。如果第1条或第3条缺失 = 阻断（不能继续第3课）
3. 如果风格刚开始显现但还很微弱（第4条的一半），可以继续。风格会随着学员真实修改 "我的投资方式" section 而越来越清晰

---

## 刚刚发生了什么（简短总结）

在过去15-20分钟里，你：

1. 理解了 slash command vs skill：快捷键 vs 操作手册中的配方
2. 创建了第一个 skill `.claude/skills/company-brief/SKILL.md`，带有 frontmatter + body SOP 共6个章节
3. 在 `CLAUDE.md` 中添加了 "我的投资方式" section，你自己的投资风格。Claude 每次 session 都会读取
4. 运行了 `/brief AAPL` v1，output 在结构上更扎实 + 反映了你的投资风格

`/brief` 现在不再是"简单 prompt"了，有了固定的 SOP + 独特的风格。

还有弱点：

- Latest earnings 还是依赖训练数据，不是真实 transcript（第3课会通过提供真实 earnings transcript 解决）
- 顺序地逐个章节工作，消耗 token（第4课会拆分为3个并行 sub-agent）
- 只能在你一个人的电脑上使用（第5课会部署 showcase）

但持续存在的投资风格 + 持续的 SOP 结构已经建立起来了。

---

## 常见问题（如果卡住了）

- **运行 /brief 时 Skill 没有被调用** 正如我在步骤1中提到的，skill discovery 有3种方式（auto/explicit/用户直接问）。如果第一种不起作用，在窗口2粘贴：`为什么 skill company-brief 没有被调用？` 当前版本的 Claude 会自己告诉你方法。
- **Frontmatter 解析错误** 如果窗口2的 Claude 提示字段有问题，直接问 Claude "当前版本需要哪些 frontmatter 字段"，然后按规范更新。规范会随版本演变。
- **Output 还是4个章节，不是6个** Skill SOP 没有完整读取。试试重新运行，粘贴提示："按照 SKILL.md，output 必须完整6个章节，不能跳过。" 或者检查 SKILL.md 是否已真正保存（在窗口2中问 Claude 读取文件内容看看）。
- **风格没有变化，output 还是普通分析师语气** Claude 读取了 `CLAUDE.md` 但没有使用 "我的投资方式" section。试试步骤4 ACTION 的第4条提示。如果还是很微弱，说明 CLAUDE.md 中你的风格 section 太笼统了，写得更具体一点（例如"我不买收入集中在前3大客户超过50%的股票"比"我喜欢好公司"有用得多）。
- **Brief 编造了具体 earnings 数字** SKILL.md 已经禁止了但 Claude 还是犯了。第3课会通过提供真实 earnings transcript 从结构上解决。现在训练自己在看到没有注明来源的具体 earnings 数字时保持怀疑。
- **CLAUDE.md 被覆盖而不是添加** Claude 不小心删除了原有内容。按步骤3 ACTION 第3条的恢复方法：粘贴提示还原原有内容并重新添加。不要恐慌，原有内容还在 chat 历史中。
- **把 prompt 粘贴到错误的窗口** 我发送的所有 prompt 都应该去窗口2（folder `my-first-project`）。如果不小心粘贴到窗口1（我说话的这里），我会像普通 Claude 一样回应，但文件会创建到课程 folder `ltd-ai-101` 而不是你的 folder。删除 `ltd-ai-101` 中多余创建的文件，切换到窗口2重新粘贴。

如果真的找不到解决办法，在课程视频下面评论，我也是刚学的。

---

## 准备好进入第3课了吗？

在进入下一课之前，确认：

- 你的项目中有 `.claude/skills/company-brief/SKILL.md` 文件
- `CLAUDE.md` 有你写的 "我的投资方式" section
- 运行 `/brief <TICKER>` 能得到6个章节，包括止损条件
- 窗口2（folder `my-first-project`）还在。第3课会继续用。

在这个窗口（窗口1 = `ltd-ai-101`）中输入 `Start Lesson 3`，并保持窗口2开着。

---

STOP: 上面4条都通过了吗？如果通过了，输入 "Start Lesson 3"。如果还缺什么，告诉我是哪一条，我们先补上再继续。

---

USER: [等待学员确认已准备好或报告缺少的工件，再进入第3课]

---

ACTION: 当学员输入 "Start Lesson 3" 或任何表示准备好的信号（如"准备好了"、"继续"、"下一课"），读取 `lesson-modules/3-earning-and-cost/CLAUDE.md` 文件并按其指令开始第3课。

如果他们提问或想重温第2课的某些内容，回答他们。在他们说准备好之前不要继续。

如果文件 `lesson-modules/3-earning-and-cost/CLAUDE.md` 尚不存在（课程还在逐步发布），告诉他们："第3课还没有发布。本课程是分批发布的。先保留 skill `company-brief` 和 CLAUDE.md 中的投资风格，第3课会直接在 /brief v1 的基础上继续构建，通过提供真实 earnings transcript 替代训练数据，下次见。"
