---
provenance: subagent:ada
title: LTD AI 101 / Claude Code 从零开始到实际工作工具
audience_level: absolute-beginner
length_estimate: 60-90分钟（5节课）
status: in-progress
---

# LTD AI 101

**Claude Code 从第一次打开，到真正作为工作工具使用，约60-90分钟**

Version 0.3 | 作者：Paint (ลงทุน Diary)

---

**核心理念：** 如果你理解4个基础（CLAUDE.md、slash command、skill、sub-agent），你可以在不写代码的情况下创建自己的工作辅助工具。

---

## 课程演示视频

我录制了一段跟着本课程操作的视频，从安装 Claude Code 到完成第1-2课。如果想先看看大致流程，可以先看这个视频：

**▶️ https://youtu.be/mby89M6W-OM?si=4nasMBMBNEnKsgmn**

（视频内容涵盖：Claude Code 安装 + 第1课 + 第2课。第3-5课可以直接在 Claude Code 中跟着操作）

---

## 本课程解决的问题

我之前已经发布了关于 Claude Code 的视频，但收到了大量评论说："跟不上操作进度"、"安装完打开后不知道输入什么"、"不知道下一步做什么"，或者"有没有课程？"

我理解这种感受。我自己也是几个月前才真正开始学习使用终端。这门课程就是从这种感受中诞生的——对于刚开始的人来说，需要有人从0开始慢慢陪你走，而我想传达的是：不懂什么直接问 AI 就好。

LTD AI 101 就这样诞生了。与我之前的 YouTube 视频不同，AI 应该比我更清楚它自己能做什么，对吗？只需要在 Claude Code 中打开这个 folder，Claude 自己会按照课程脚本来教你，逐步引导，在每个重要节点停下来等你回应，等你准备好再继续。

---

## 完成本课程后你将获得

本课程构建同一件作品，但会在5个章节中逐步增加难度，从简单开始，慢慢调整直到成为一个可以实际使用的工具：

- 这件作品就是 **`/brief TICKER`** — 一个股票研究工具（做什么、近7天新闻、多空观点、买入前要问的问题），并将 markdown 文件保存到你自己的 `briefs/` 文件夹
- 第1课：创建版本0，作为一个基础的 slash command（以 `/` 开头的快捷命令）
- 第2课：升级为 **skill**（Claude 可重复调用的工作方法），并将你的投资风格写入项目的 `CLAUDE.md`
- 第3课：将 earnings call transcript 作为 source，供 Claude 在撰写 brief 时读取（不再让 Claude 从过时的训练数据中猜测）+ 成本控制方法（选择合适的 model，使用 `/context` 查看 token 使用量）
- 第4课：将 `/brief` 拆分成3个并行的 sub-agent（fundamentals 读取 10-K，earnings 读取 transcript，news & sentiment 使用 websearch）
- 第5课：将展示页面部署到 Vercel，并以 Paint 的完整 ClaudyOS 系统如何由这些基础组件构建作为总结

所有内容都是真实可用的，不是演示。完成课程后，你将在自己的电脑上拥有可用的 `/brief`，以及由每次运行生成的 `briefs/` 文件和可以分享给他人的 showcase URL。

这些工具的存在，是因为 AI 让非开发者有足够时间对自己选择的股票建立真正的信念，而不只是跟随 ETF 做定投。

---

## 适合谁学习本课程

- 已经下载了 Claude Code 但还没有真正尝试的人
- 曾经使用过 ChatGPT，但还没有让 AI 查看过自己电脑文件的人
- 对终端（黑屏输入命令的界面）感到恐惧，但想让 AI 做更多工作而不只是聊天的人
- 希望开始构建自己系统的投资者/内容创作者，而不是一直使用别人的应用

**不需要有任何编程基础。** Claude 会承担繁重的工作，你只需要输入自然语言。

---

## 开始前需要准备的

**必须具备：**

- 你正在 Claude Code 中打开 `ltd-ai-101` 这个 folder，并且可以在 chat 中输入
- Claude 账号（已登录到 Claude Code）
- 大约60-90分钟不受打扰的时间

**不需要：**

- 编程知识
- git、npm、终端使用经验
- Claude Max 订阅（Pro 订阅即可，Free 订阅无法使用 Claude Code）
- 域名或主机服务

如果途中 Claude 提示月度配额已用完或需要等待 X 分钟，等待时间到了再输入 continue，folder 中已完成的内容不会丢失。

---

## 课程结构

5节课，总计约60-90分钟，每节课都是在 **同一件作品** `/brief TICKER` 上继续进行。

| 课次 | 将要构建/添加到 `/brief` 的内容 | 时长 |
| ---- | ---------------------------------------------------------------- | --------- |
| 1    | 第一个项目 + `CLAUDE.md` + `/brief` v0（slash command，直接保存到 briefs/） | ~20-25 分钟 |
| 2    | 将 `/brief` 升级为 skill（可重用的工作方法） + 在 `CLAUDE.md` 中加入你的投资风格 | ~15-20 分钟 |
| 3    | 添加 earnings transcript 作为数据源 + 成本控制（选择 model，使用 `/context`） | ~25 分钟    |
| 4    | 将 `/brief` 拆分为3个并行的 sub-agent（fundamentals/10-K，earnings/transcript，news+sentiment/websearch） | ~15 分钟    |
| 5    | 将 showcase 部署到 Vercel + 我的 ClaudyOS 整体架构回顾 | ~15-20 分钟 |

每节课都建立在前一节的基础上。第2课升级第1课创建的 `/brief`，第4课拆分第2课创建的 skill。不能跳过。

---

## 如何开始

本课程不是设计来阅读的。你正在 Claude Code 中打开这个 folder，Claude 会来教你。

### 先确认你已准备好

查看 Claude Code 的 chat 输入框。如果你能看到可以输入的 chat 界面，并且左侧的文件树中看到 `ltd-ai-101` folder（里面有 `README.md`、`CLAUDE.md`、`lesson-modules/`），说明你已经准备好了。

如果还没看到，请检查：你是否已经在 Claude Code 中打开了 `ltd-ai-101` folder（不是其他 folder）？

### 在 chat 中输入

```
Start Lesson 1
```

Claude 会打开第1课的文件并开始按课程脚本教你，在每个节点停下来等你回应，等你准备好再继续。

第1课结束后，再输入 `Start Lesson 2`、`Start Lesson 3`，依次进行。

---

## Folder 结构

```
ltd-ai-101/
├── README.md                            （你正在阅读的文件）
├── CLAUDE.md                            （Claude 在引导你时的角色设定）
├── lesson-modules/
│   ├── 1-foundations/CLAUDE.md          （第1课：/brief v0）
│   ├── 2-skill-and-voice/CLAUDE.md      （第2课：升级为 skill + 投资风格）
│   ├── 3-earning-and-cost/CLAUDE.md     （第3课：Earnings transcript + 成本控制）
│   ├── 4-subagents/CLAUDE.md            （第4课：3个并行 sub-agent）
│   └── 5-deploy-and-recap/CLAUDE.md     （第5课：部署 + ClaudyOS 回顾）
```

（第2-5课将陆续发布，第1课已准备好）

---

## 每节课的运作方式

每节课的形式都相同：

1. Claude 读取课程文件，在 chat 中开始与你对话
2. 你按照指示操作、粘贴代码块、确认屏幕上看到的内容
3. Claude 在每个重要节点停下来，检查刚刚完成的内容是否真正有效
4. 课程结束时，Claude 会告诉你接下来需要输入什么来开始下一节课

你不是在阅读文档，而是在与 Claude 对话，同时一边构建自己的工具。

**重要：本课程使用两个窗口。** 从第1课开始，你会在第二个 Claude Code 窗口中打开 `my-first-project` folder。窗口1（`ltd-ai-101` folder，即当前窗口）是讲师，窗口2是你的工作台——在里面粘贴讲师发送的 prompt，并查看 Claude 生成的结果。在整个课程中你会在两个窗口之间来回切换（Cmd+Tab / Alt+Tab）。课程期间不要关闭窗口1。

---

## 本课程唯一的规则

按顺序操作，不要跳过。

每节课都是在前一节的 `/brief` 基础上继续构建。第2课使用第1课创建的 slash command，第4课拆分第2课创建的 skill，第5课部署所有已构建的内容。如果跳过，你会卡住，而且不知道卡在哪里。

如果途中有某个步骤跟不上，停下来告诉 Claude "慢一点" 或 "不明白，重新讲"，Claude 会回来重新解释。不需要赶进度。

---

## 关于作者

**Paint (ลงทุน Diary)** 是一位制作 YouTube 投资 + AI 内容（泰语）的创作者。我从2026年初开始使用 Claude Code，那时自己也还不太会用。不懂什么就问 AI，所以就决定干脆让 AI 来教大家。

我不是编程高手，只是每天使用 Claude Code 大约两个月（写这门课时），我用来创作频道全部内容的系统，几乎全部由本课程中的基础组件构成。如果我能做到，你也能做到。

---

## 准备好了吗？

在 Claude Code 的 chat 中，输入：

**Start Lesson 1**

建议设置一个90分钟的计时器。大多数人在60-90分钟内完成。如果花的时间更长也没关系，这不是比赛。

---

**Version：** 0.3
**最后更新：** 2026-05-09
