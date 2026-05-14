---
provenance: subagent:ada
lesson: 5
title: 把 /brief 发布到网上 + 你刚刚建成的 ClaudyOS 全貌
---

# Lesson 5: 把 /brief 发布到网上 + 你刚刚建成的 ClaudyOS 全貌

**Time: ~15-20 min**

**You'll finish with:** 一个展示你所有 brief 的公开网页（每个 brief 可点击查看），部署到 Vercel 上，有一个 `*.vercel.app` 的 URL 可以直接通过微信/Twitter 发给任何人。再加上一个对"ClaudyOS"的全局视角：你在 Lesson 1-4 里建的东西，作为一个分层系统来看，每一课增加了哪一层。最后是 3 个把同样的 pattern 用在其他工作上的例子。

Window 1（folder `ltd-ai-101`）还是我。Window 2（folder `my-first-project`）继续从 Lesson 4 保持打开。**这一课和 Lesson 1-4 的不同在于：前半段你要离开 Claude Code 去浏览器。** 我会全程告诉你现在是在 Claude Code 操作还是在浏览器操作。

如果想中途休息，输入 `PAUSE`，我会帮你保存，随时可以回来继续。

---

## What you're building today

Lesson 4 结束后，你手里有：

- `/brief TICKER` 已拆分成 3 个 sub-agent（fundamentals/10-K，earnings/transcript，sentiment/websearch），并行运行
- Skill `company-brief` 负责 SOP，6 个 section
- `.claude/agents/` 里的 3 个文件（fundamentals/earnings/sentiment 或你起的名字），每个文件是对应 agent 的 source-of-truth，skill 按名字调用
- `CLAUDE.md` 里有你的投资者风格
- `sources/<TICKER>/` 里有 earnings transcript + 10-K excerpt，提供真实数据
- `briefs/<TICKER>.md` 里有从 Lesson 1-4 积累下来的多个文件

问题是，这些东西都只在你自己的电脑上。要发给朋友，或者发到社交媒体，很麻烦。Lesson 5 解决这个问题。

计划分 2 个半部分：

1. **前半部分（约 10 分钟）**：创建一个列出所有 brief 并附链接的 showcase HTML 页面，然后部署到 Vercel 获得公开 URL。
2. **后半部分（约 5-10 分钟）**：ClaudyOS 全貌，你刚刚建成的东西作为分层系统来看，以及 3 个把 /brief pattern 用在其他工作上的例子。

---

ACTION: 用中文简短问候学员。确认开始 Lesson 5（约 15-20 分钟，是这门课中最后一课）。告诉他们这是压轴一课，前半段要离开 Claude Code 去浏览器操作。然后问：

"开始之前，先确认一下 Lesson 4 的成果。在窗口 2（folder `my-first-project`）里，试着粘贴：

```
检查这个项目的 3 件事：
1. 列出 .claude/agents/ 里的所有文件，对每个文件打开并告诉我 frontmatter 里 name: 字段的值
2. 打开 .claude/skills/company-brief/SKILL.md，显示 body 的 Steps section，告诉我是否有按名字调用 sub-agent（引用了 .claude/agents/ 里哪些名字），还是内联的大块 brief
3. 列出 briefs/ 里的所有文件，并计数
```

然后告诉我：(a) sub-agent 文件有几个，每个的 name: 是什么，(b) SKILL.md Steps 是按名字调用 agent 还是内联 brief，(c) `briefs/` 里有几个文件，都是什么 ticker。"

---

STOP: 等待学员报告：
1. `.claude/agents/` 里的文件数量和名字（应该有 3 个，每个有 `name:` 字段）
2. SKILL.md Steps section 是按名字调用 agent（和 `.claude/agents/` 里的名字匹配），还是内联大块 brief（= Lesson 4 没完成）
3. `briefs/` folder 里的文件数量和 ticker 名称
4. 确认窗口 2 还开着，目录是 `my-first-project`

---

USER: [Waits for student to report L4 artifacts + brief inventory]

---

ACTION: When the student responds:

1. 如果 sub-agent 有 3 个（有 frontmatter `name`）+ SKILL.md Steps 按名字调用 agent 且和 `.claude/agents/` 里的名字匹配 + briefs 有 3 个以上文件 + 窗口 2 开着，say "好，准备就绪，showcase 会很充实。进入 Step 1。" Move to Step 1.
2. 如果 `briefs/` 只有 1-2 个文件，**先不要进入 Step 1**，回答："Showcase 有 3 个以上 brief 会更有质感。在窗口 2 对你感兴趣的 1-2 只股票运行 `/brief <TICKER>`（比如 NVDA、GOOGL、MSFT 或者你还没 brief 过的），等 `briefs/` 里有 3 个以上文件后告诉我。" Wait，在 briefs 够数之前不继续。
3. 如果 `.claude/agents/` 是空的，**而且学员说跳过了 Lesson 4**（比如"跳过 L4"、"L4 没通过"、"skip L4"、"用的是 L3 的 /brief v2"），接受这个情况，回答："Lesson 4 没通过，没关系，showcase 用 /brief v2 也能正常工作。直接进 Step 1。" Move to Step 1.
4. 如果 `.claude/agents/` 有 3 个文件，**但 SKILL.md Steps section 还是内联 brief（没有按名字调用 agent）**（= Lesson 4 Step 3 没完成，agent 文件是摆设，skill 没有真正使用），先回答："Lesson 4 还没完成。agent 文件有了，但 skill 没有按名字调用它们，所以 sub-agent dispatch 其实没发生。回去做 Lesson 4 Step 3，在窗口 2 粘贴：'打开 .claude/skills/company-brief/SKILL.md，只修改 Steps section，让它按名字调用 3 个 agent（名字来自 .claude/agents/ 里 frontmatter `name:` 的值），使用当前版本 Claude Code 支持的命名 sub-agent 语法。Output format + Voice rules + frontmatter 不要动。'完成后回来告诉我。" Wait for fix before proceeding.
5. 如果 sub-agent 文件缺少 `name:` frontmatter（比如只有 body，或者 frontmatter 里没有 `---` 块），回答："agent 定义还不完整，每个文件需要有 frontmatter `name:` + `description:` 在 body 上方，在 Lesson 4 Step 3 里写得很清楚。请先补全。" Wait for fix.
6. 如果 sub-agent 文件缺少（只有 1-2 个，或者没有），**而且学员没有说跳过 Lesson 4**，先问："你的 Lesson 4 通过了吗？sub-agent 文件丢了，还是你跳过了 Lesson 4？如果通过了，再检查一下 `.claude/agents/`；如果跳过了，Lesson 3 的成果已经够用，告诉我你要跳过，直接继续。" Wait for clarification before proceeding.
7. 如果窗口 2 已经关闭，让学员先重新打开 `my-first-project` folder 的 Claude Code。
8. 如果学员用了不是 `my-first-project` 的 folder 名字，后面所有提到 `my-first-project` 的地方都用那个名字替换。

---

## Step 1: 创建 showcase HTML 页面

在部署之前，先有东西可以部署。我们让窗口 2 的 Claude 生成一个静态网页（`showcase/index.html`），读取 `briefs/` 里的所有文件，渲染成一个 gallery，每张卡片可以点击查看。

**Static（静态网页）** 意思是没有服务器，没有数据库，只是一个 HTML + CSS 文件，浏览器加载直接显示，不需要任何复杂的构建步骤。这是 Vercel 部署最简单的格式。

**设计选择**（我替你做了决定，因为这一课不教网页设计）：

- 单页面（`index.html`）作为 brief 的索引
- 每个 brief 渲染成自己的子页面（用简单的 embed 方式，把所有 brief 内容都硬编码在同一个文件里，最简单）
- 如果 Claude 选了其他方式（比如把所有 brief 内容直接硬编码在 index.html 里），也完全可以，因为没有 build 步骤

ACTION: 把这段 prompt 交给学员，让他们粘贴到**窗口 2**（folder `my-first-project`）。说："复制这段内容，粘贴到窗口 2 的 chat 里。如果窗口 2 在 Plan mode，Claude 会先说计划，读一下计划然后按步骤 approve。如果在 Auto mode，会直接运行。"

````text
在项目根目录创建 showcase/ folder（如果还没有的话），然后创建 showcase/index.html，要求：

1. 读取这个项目里 briefs/*.md 的所有文件
2. 渲染成单页 HTML，使用纯 HTML + 最简单的 CSS（不需要 build 步骤，不用 React，不用任何框架）
3. 首页显示 brief 的 gallery：每个 ticker 一张卡片，ticker 作为标题，文件的创建日期（从 mtime 或文件里的日期字段获取），Company snapshot section 的前 1-2 句话作为预览
4. 点击卡片之后展开或跳转查看完整 brief，从 markdown 渲染（用最简单的 embed 方式就好，把每个 brief 的 HTML 内容都硬编码在同一个文件里，不要用需要 fetch 的外部脚本）
5. CSS 追求干净可读，不需要好看：白色背景，max-width 800px，sans-serif 字体，适当 padding
6. 不能使用 build tool，不能有 npm install，单个 HTML 文件直接在浏览器里打开就能用

创建之前列出计划，说明是把所有 brief 内容 embed 在同一个 index.html 里还是拆成子文件（选 embed 在 1 个文件里，这样 Vercel 部署最简单），如果在 Plan mode 先等 approve。

立刻执行。
````

---

STOP: 告诉我：

1. 窗口 2 的 Claude 怎么回应的？（先说计划还是直接创建）
2. 如果创建好了，让窗口 2 的 Claude 列出文件："显示 showcase/ folder 里的文件"，应该至少有 `showcase/index.html` 这一个文件。
3. 让窗口 2 的 Claude 告诉你完整路径："显示 showcase/index.html 的完整路径"，记下来，等一下 drag 的时候会用到。

---

USER: [Waits for student to confirm showcase/index.html created and report full path]

---

ACTION: When the student responds:

1. 如果文件创建在 `showcase/index.html`（相对项目根目录）并且可以使用，say "好，在部署之前先本地预览一眼。" Move to Step 2.
2. **Plan mode 分支：** 如果 Claude 要求 approve，让学员 approve 计划。如果计划里有奇怪的东西（比如 Claude 要 install npm 或创建其他 folder），先 reject，然后粘贴提醒："不能使用 build tool，不能有 npm，单个 HTML 文件直接在浏览器里打开就能用。" Wait for clean plan + creation.
3. 如果 Claude 创建了多个文件（比如把每个 brief 单独拆成子文件 + index.html），也没问题，告诉学员："可以，把整个 folder 都保留。等一下 drag 进 Vercel 的时候，我们会把整个 `showcase/` folder 拖进去，Vercel 会部署整个 folder。"
4. 如果 Claude 没有真正读 briefs/，而是用了占位符，在窗口 2 粘贴："刚才生成了 showcase/index.html，有没有真正读取项目里的 briefs/*.md？还是用的占位符？如果是占位符，重新生成，这次读取真实文件。" 等真实内容出现。
5. 如果路径不对（比如创建在项目外），让窗口 2 的 Claude 把它移到项目根目录的 `showcase/`。

---

## Step 2: 在本地预览，然后再部署

在发布到公网之前，先看看本地的效果。Vercel 部署很快，但如果 HTML 本地就有问题，部署上去也还是有问题。

ACTION: 告诉学员在**文件浏览器**（Finder/资源管理器，不是在 Claude Code 里）做这件事：

1. 打开 Finder（Mac）或文件资源管理器（Windows）
2. 找到 `my-first-project/showcase/` 这个 folder
3. 双击 `index.html`
4. 你的默认浏览器会打开，显示 showcase 页面

如果不想跑去 Finder，也可以在窗口 2 粘贴："显示刚才创建的 showcase/index.html 的完整文件系统路径"，把 Claude 给的路径复制到浏览器地址栏里（以 `file:///` 开头）。

---

STOP: 告诉我：

1. showcase 页面在浏览器里打开了吗？
2. 你能看到你做过的每个 brief 的卡片（AAPL 或其他 ticker）吗？卡片数量和 `briefs/` 里的 ticker 数量一致吗？
3. 点击之后能展开或滚动查看完整 brief 吗？

---

USER: [Waits for student to confirm preview looks reasonable]

---

ACTION: When the student responds:

1. 如果预览效果 OK，卡片完整，可以点击，say "好，准备部署了。下一步要离开 Claude Code 去浏览器。" Move to Step 3.
2. 如果预览是空白或报错，在窗口 2 粘贴："showcase/index.html 在浏览器里打开是空白/报错，检查 HTML 是否有效 + 是否真正读取了 briefs/ + 修复，让它能正常渲染。" Re-preview.
3. 如果卡片有缺漏（比如 briefs/ 里有 4 个文件但 showcase 只显示了 2 个），粘贴："showcase/index.html 漏了一些 brief，列出 briefs/ 里的所有文件，然后重新生成，把每个文件都包含进去。" Re-preview.
4. 如果预览 OK 但外观很难看（文字紧在一起，没有 padding），不要现在修。先让学员看完整个部署流程，外观之后再迭代。
5. 如果学员在浏览器里打不开文件路径（Windows 路径问题），备选方案：让窗口 2 的 Claude 在 `showcase/` folder 里运行 `python -m http.server 8000`，然后在浏览器打开 `http://localhost:8000`。先在窗口 2 粘贴 `python --version` 或 `python3 --version` 测试。如果有报版本号 = 可以用。如果报错，跳过预览直接部署就好。

---

## Step 3: 注册 Vercel + 准备部署

**Vercel** 是一个静态（和动态）网页部署服务，免费（free tier，不需要信用卡）。为什么不用 GitHub Pages？GitHub Pages 需要 git repo + push 代码，对初学者不友好。Vercel 可以直接在网页上 drag folder，简单很多。

**诚实说明：** Vercel 的 UI 在我录课和你学习之间可能已经更新了。如果按钮名称和我说的不一样，试试截图发给窗口 2 的 Claude 问"哪个按钮是部署/导入？"或者 Google "Vercel deploy folder"，看看最新的实际界面。大的步骤应该差不多：注册 → 新项目 → 导入 folder/拖拽 → 部署。

ACTION: 告诉学员在**浏览器**里做这件事（不是在 Claude Code 里）：

1. 打开新的浏览器 tab，访问 `https://vercel.com`
2. 点击右上角 Sign Up
3. 选择用 email 注册（或者 GitHub 也可以，如果有的话）。Email 对初学者最简单。
4. 如果 Vercel 发了验证邮件，打开邮件点击验证链接
5. 验证后选 plan = Hobby（免费），不要误选 Pro（收费）
6. 回到 Vercel dashboard，停在那里等下一步

（如果 UI 问 team name 或 project name，随便起一个记得住的，比如 `my-first-deploy`。）

---

STOP: 告诉我：

1. 注册成功了，已经在 Vercel dashboard 里了，对吗？
2. Dashboard 上有哪些明显的按钮？（"Add New"、"Import Project"、"Deploy" 或者类似的）告诉我你看到了什么按钮名称。

---

USER: [Waits for student to confirm Vercel signup + report visible buttons]

---

ACTION: When the student responds:

1. 如果注册成功，看到了部署/导入/添加的按钮，say "好，下一步拖文件夹进去。" Move to Step 4.
2. **验证邮件没收到**：让学员检查垃圾邮件，等 2-3 分钟，如果还没有，用另一个 email 重新注册（Gmail 通常没问题）。如果用的是公司邮件可能被过滤了。
3. **不小心选了 Pro plan**：让学员去 Settings → Billing → Downgrade to Hobby，不要留着，不然下次会被收费。
4. **UI 看起来和我说的不一样**（按钮换了名字，布局变了）：告诉学员："Vercel UI 更新很频繁。试试截图发给窗口 2 的 Claude 问'哪个按钮是导入 folder 或部署 folder'，Claude 能看截图。" 然后按 Claude 说的做。
5. 如果学员想换 Netlify 或其他平台，也可以，流程类似，但我没有一步步测试过 Netlify 等，Lesson 5 里的内容仍然需要学员自己摸索。

---

## Step 4: 把 folder 拖进 Vercel

这是真正部署的步骤。**Vercel UI 的标签可能因版本不同而不同**，我说的按钮名称可能是 "Add New"、"Import Project" 或 "Deploy"，取决于版本。尽量按照图案和语义来找相近的。

ACTION: 告诉学员在 **Vercel 浏览器 tab** 里做这件事：

1. 点击看起来像 "Add New" 或 "Import Project" 或 "Deploy" 的按钮（在 dashboard 上，按钮可能是黑色或者带 +）
2. 如果 Vercel 让你选择来源：选择写着 "Deploy from folder" 或 "Upload" 或 "Import without Git" 或类似的选项，**不要选 "Import from GitHub"**，我们这一课不用 git
3. 屏幕上会有一个拖拽区域。切换到 Finder/资源管理器
4. 把 `showcase/` folder（整个 folder，不是单独的 index.html 文件）从 `my-first-project/` 里拖进 Vercel 的拖拽区域
5. 等 Vercel 上传 + 自动检测这是个静态网站
6. 如果 Vercel 问你 project name，起一个记得住的（比如 `my-briefs` 或 你的名字 + briefs）
7. 点击 "Deploy" 按钮（或类似名称）
8. 等 30-60 秒让 Vercel 构建 + 部署

**找不到拖拽区域的话**：有时候 Vercel 给的是 "Browse" 按钮让你去选 folder，效果一样，结果相同。

**拖进去不接受的话**：试试先把 `showcase/` folder 压缩成 `.zip`，然后把 .zip 拖进去。（Mac：右键 folder → 压缩；Windows：右键 → 发送到 → 压缩文件夹）

---

STOP: 告诉我：

1. 拖拽/上传成功了吗？
2. Vercel 显示了构建/部署进度吗？
3. 现在 Vercel 给你 `*.vercel.app` 的 URL 了吗？URL 长什么样？

---

USER: [Waits for student to confirm deploy completed + report URL]

---

ACTION: When the student responds:

1. 如果部署成功，有了 `*.vercel.app` 的 URL，say "东西上网了，是公开的了。在手机上测试一下再关。" Move to Step 5.
2. **Build failed**：看 Vercel 显示的错误信息。如果说 "no index.html found"，学员可能是把单个文件而不是整个 folder 拖进去了，或者拖进去的 folder 根目录里没有 index.html。让学员检查后重新拖 `showcase/` 这个整个子文件夹（不是父级的 `my-first-project/`）。
3. **部署后 404**：有时候 Vercel 需要 30-60 秒完成传播（propagate = 把部署推广到全球各地的 edge server，通常 1 分钟内完成）。等 1 分钟后刷新 URL。如果 2 分钟后还是 404，看 Vercel dashboard 里的 Deployment status，可能 build 还没结束。
4. **URL 打开了但页面是空白**：HTML 没有渲染出来。把 URL 发给窗口 2 的 Claude 问："打开这个 URL 后页面是空白的，可能是什么原因？" Claude 没办法直接访问 URL，但会建议调试步骤（打开 DevTools（DevTools = 浏览器开发者工具，Mac 按 Cmd+Option+I，Windows 按 Ctrl+Shift+I 打开），看 console 错误）。按建议做。
5. **拖拽和 zip 都不行**：让学员打开 Vercel 文档，搜索"deploy static site folder"，找今天版本的官方教程。我测试了拖拽部署，其他方式没有验证过。
6. **错误提示"no index.html found"**：学员可能是把 `my-first-project/` 整个父 folder 拖进去了，让他们只拖 `showcase/` 子文件夹。

---

## Step 5: 在手机上测试公开 URL

这是确认东西已经真正公开的时刻：在你自己的手机上打开 URL，不要登录 Vercel 的 mobile 浏览器。如果页面出来了 = 成功，网上任何人都可以打开。

ACTION: 告诉学员在**手机**上做这件事（不是在开发电脑上）：

1. 拿起手机，暂时关掉家里的 Wi-Fi 用 4G/5G 也可以（这样可以确认不只是局域网内能看到），或者懒得这么做直接用 Wi-Fi 也行，Vercel 是公开 CDN（CDN = Content Delivery Network，负责把静态文件分发到全球各地的 server 网络，Vercel 有自己的 CDN，你的 URL 在全球都加载很快），本来就是公开的。
2. 打开手机浏览器（Safari 或 Chrome）
3. 输入 Vercel 给的 `*.vercel.app` URL
4. showcase 页面应该和桌面端看起来差不多

---

STOP: 告诉我：

1. 页面在手机上出来了吗？
2. 手机上看到的卡片和桌面端一样完整吗？
3. 点击/tap 之后能滚动查看完整 brief 吗？

---

USER: [Waits for student to confirm public mobile access works]

---

ACTION: When the student responds:

1. 如果手机上正常了，say "好，部署完成，把 URL 发给朋友就行了。Lesson 5 前半段结束，后半段来看你刚刚建成了什么。" Move to Step 6（ClaudyOS overview）.
2. 如果手机上页面排版乱了（mobile layout 有问题），不要现在修，say "现在部署的结构没问题，mobile 响应式可以之后再迭代。回到窗口 2 里让 Claude 加 `<meta name='viewport' content='width=device-width, initial-scale=1'>` 和基本的 mobile CSS，但现在先继续。" Move to Step 6.
3. 如果手机加载不出来（超时/SSL 错误），先确认手机网络正常。如果正常，在桌面端用隐身窗口（没有登录 Vercel）打开 URL，如果隐身窗口也打不开 = 部署还没传播到，再等 1-2 分钟。如果隐身窗口能打开 = 是手机网络问题，和 Vercel 无关。

---

## Step 6: 你刚刚建成的 ClaudyOS 全貌

（这一步在窗口 1 进行，不需要在窗口 2 粘贴任何内容。）

5 节课，你分别构建了很多独立的东西。这里我来把它们整合在一起，让你看到，其实这是**一个分层叠加的系统**。Paint 管自己的版本叫 **ClaudyOS**，因为它像操作系统一样工作：Claude 是 kernel，其他东西一层层叠在上面。

ClaudyOS 的 mental model：

```
┌─────────────────────────────────────────────────┐
│  Public layer  →  Vercel 部署（Lesson 5）         │  ← 公开 URL，任何人都能看
├─────────────────────────────────────────────────┤
│  External memory  →  Earnings transcript + 10-K │  ← 直接来自公司的文件，
│                       （Lesson 3-4）            │     Claude 在工作时读取
├─────────────────────────────────────────────────┤
│  Services  →  Sub-agents（Lesson 4）             │  ← 专职员工，并行工作
├─────────────────────────────────────────────────┤
│  OS layer  →  CLAUDE.md + skill +               │  ← context + SOP + 快捷键
│              slash command（Lesson 1-2）         │
├─────────────────────────────────────────────────┤
│  Kernel  →  Claude Code                         │  ← 运行一切的底层
└─────────────────────────────────────────────────┘
```

从下往上读：

- **Kernel = Claude Code** 这个是 Anthropic 做好给你的，你不需要构建，只需要打开用。
- **OS layer = CLAUDE.md + skill + slash command** 你在 Lesson 1-2 自己创建的东西。项目 context（CLAUDE.md），SOP（skill），快捷键（slash command）。这 3 件东西就是你的项目的"操作系统"，Claude 每次打开 folder 都会读取它们。
- **Services = Sub-agents** Lesson 4 把 /brief 拆成了 3 个专职（用你在 Lesson 4 起的名字），并行工作。每个是 `.claude/agents/<名字>.md` 里的文件，skill 按名字调用。这是 OS layer 调用的"员工"。
- **External memory = Earnings transcript + 10-K**（你在 Lesson 3-4 粘贴到 `sources/<TICKER>/` 里的文件。）Claude 自己的记忆有限，外部文件是存放真实数据的地方，这些数据在 Claude 训练时没有，但可以在工作时读取。
- **Public layer = Vercel 部署** Lesson 5，把本地的东西推到网上，任何人都能看。

每一课你增加了一层，没有哪一课需要从头重建整个系统，就是一层一层地叠。

**为什么这张 map 重要：** 你之后要 build 的任何东西，其实都只是增加/修改某一层，不需要重新开始。

- 想让 /brief 更聪明 = 改 skill SOP（OS layer）
- 想让数据更新鲜 = 更新 external memory（Lesson 3 层）
- 想让速度更快 = 增加 sub-agent 或调整并行（Lesson 4 层）
- 想让别人也能用 = 改 public layer（Lesson 5）

这就是为什么 Paint 不怕开始新工具。要 build 新工具，就先把它 map 到这些层里，然后一层一层做，就像你刚才做的 5 节课一样。

---

STOP: 看看上面那张 map，想想刚刚过去的 5 节课。你觉得哪一层在你的成果里还不够稳固？（不需要现在去修，只是观察一下自己的感受。）告诉我你觉得哪一层还是 weak 的。

---

USER: [Waits for student to reflect on which layer feels weakest]

---

ACTION: When the student responds:

1. 简短地 acknowledge 他说的那一层，不要深入建议或 deep dive（这不是这一步的目标），说："好，能看出来哪一层 weak，本身就是完成课程后要有的技能。Paint 自己学完类似的课程后做的事，是选 1 层最 weak 的去迭代，直到满意，再去下一层。"
2. 不要顺势推荐 skill 列表或 tool 列表，reflect 本身就是 output。Move to Step 7.
3. 如果学员说"每一层看起来都差不多，有点迷糊"，也没问题，说："正常的。部署结束后多玩两天 URL，哪一层需要改的感觉会自然来。不用急。" Move to Step 7.

---

## Step 7: 3 个把 /brief pattern 用在其他工作上的例子

你的 `/brief` 是从：skill（SOP）+ project context（CLAUDE.md voice）+ sub-agent（parallelization）+ external source（earnings transcript + 10-K）+ deploy（Vercel）构建出来的。**同样的 pattern 可以用在其他工作上**，只需要换掉 skill body 和 source。

3 个 Paint 真正用过（或试过）的例子，在你现有能力范围内：

### 1. Watchlist Scout

不再一次 brief 一个 ticker，而是创建一个 `/scout`：
- 接受一个 ticker 列表（比如你正在关注的 10 只）
- 同样的 3 个 sub-agent（用你在 Lesson 4 起的名字）扫描整个列表
- output = 一页摘要，标出哪些有大动态

用的都是你现有的东西，只是把 skill body 从"1 个 ticker → 6-section brief"改成"ticker 列表 → 每日动态摘要"。

### 2. Earnings recap

不从头做 research，而是接受一份粘贴进来的 earnings call transcript：
- Skill = "把 transcript 切成 4 个块：guidance、Q&A 里的意外、capex 评论、管理层的整体基调"
- Sub-agents = 并行读每个块
- output = 1 页按你的风格写的日记体总结

Paint 自己的 Reese agent 就是用这种 pattern 的。

### 3. Vendor / partnership / hiring brief

完全跳出投资范畴。如果你要面试候选人，或者有 vendor 来做 pitch：
- Skill = "公司/人 X，看 4 个维度：track record、和需求的契合度、定价/薪酬、做决定前要问的 3 个问题"
- Source = LinkedIn、官网、references
- output = 1 页 brief，放在 `briefs-people/` 或 `briefs-vendors/` folder 里

全是同样的东西，只是 skill SOP 换了，source 换了，folder 换了。

**我不是让你现在就去做这 3 件事。** 选 1 个和你工作最近的，课程结束后自己试着构建。这个 pattern 落地在你手里，才是这门课真正的目标。

---

STOP: 在这 3 个例子里，哪个和你的工作最接近？（简短说一下就好，不需要现在开始做。）

---

USER: [Waits for student to pick 1 adaptation that resonates]

---

ACTION: When the student responds:

1. 简短 acknowledge 他选的那个，不要推荐其他的，说："好，记在心里。Lesson 5 结束后，你手里的东西已经够自己试着构建了，不需要我再教了。" Move to closing.
2. 如果他选了我没列的第 4 个（他自己的 use case），很好，说："能 map 到自己的工作，这很好。继续。" Move to closing.
3. 如果他说"三个都差不多，都还可以"，也没问题，说："没关系，选的时候再想。不用急。" Move to closing.

---

## Step 8: 最终检查 + 结尾

（这一步在窗口 1 进行，不需要在窗口 2 粘贴任何内容。）

关闭课程之前检查：

1. 有一个 `*.vercel.app` 的 showcase URL，在手机上可以正常使用
2. 窗口 2（folder `my-first-project`）里有 `showcase/index.html`
3. 理解了 ClaudyOS 的分层 map（kernel → OS → services → external memory → public）
4. 在 3 个 adaptation idea（或你自己的想法）里选了 1 个课后想试的
5. Vercel URL 已经保存到了某个地方（备忘录、发给自己的消息），不会忘

---

STOP: 以上 5 项都通过了吗？在窗口 1（这个窗口）回复。

---

USER: [Waits for student final checklist confirmation]

---

ACTION: When the student responds:

1. 如果通过 5/5，say "完整通过，Lesson 5 通过，整门课程结束了。" Move to "What just happened" + Common Stumbles + closing.
2. 如果 URL 找不到了（忘记保存），让学员回 Vercel dashboard，找到刚才部署的 project，URL 在那里，保存好再回来。
3. 如果第 3-4 项还不够清楚，不 block。说："慢慢想没关系，对层/adaptation 的感受需要时间。Lesson 5 通过了。" Move to closing.

---

## What just happened（Lesson 5 总结）

在过去 15-20 分钟里，你做了：

1. 创建了 `showcase/index.html`，列出了 Lesson 1-4 里做过的所有 brief
2. 注册了 Vercel free tier，把 folder 拖进去部署
3. 拿到了 `*.vercel.app` 的 URL，在手机上测试确认可以公开访问
4. 把 ClaudyOS 理解为一个分层系统：kernel → OS → services → external memory → public
5. 看到了把 /brief 用在其他工作上的 3 个 pattern（watchlist scout，earnings recap，vendor brief）

---

## What just happened（整门课程总结）

回顾一下 5 节课：

1. **Lesson 1**：打开第一个项目，创建 CLAUDE.md + slash command `/brief` v0
2. **Lesson 2**：把 slash command 升级成 skill（`company-brief` SOP），在 CLAUDE.md 里加入你的投资者风格
3. **Lesson 3**：把真实的 earnings call transcript 作为 source 输入，替代从训练记忆里猜 + 用 `/context` 查看成本
4. **Lesson 4**：把 /brief 拆成 3 个定义在 `.claude/agents/` 里的 sub-agent（用你在 Lesson 4 起的名字），skill 按名字调用，agent 并行工作
5. **Lesson 5**：把 showcase 部署到 Vercel + ClaudyOS 全貌

你手里现在有：**一个属于自己的小型 OS**，在一种类型的工作（股票 brief）上能运行。同样的 pattern 在你准备好的时候可以用在其他类型的工作上。

Vercel 上的 showcase 是公开的备份，source of truth 还是你电脑里的 folder。如果想更安全，把 `my-first-project/` 整个 folder 放到 iCloud Drive 或 Google Drive 上也可以。Vercel 可以随时重新部署，但本地 folder 才是 skill 和 source 真正存在的地方。

---

直说吧，在关闭课程之前。

你刚刚安装了一个工具，用你自己的投资者语言写了 instructions，把真实的 source 放了进去，把团队拆分成 3 个 sub-agent，然后把网站部署上网了。这不是不懂技术的人能做的事。停止告诉自己做不到了。

---

## Common stumbles（Lesson 5 常见卡点）

- **Vercel 注册被卡（验证邮件没收到）**：检查垃圾邮件，等 2-3 分钟，换一个 email 再注册（Gmail 通常没问题）。不要用过滤严格的公司邮件。
- **拖 folder 不接受**：把 `showcase/` 压缩成 .zip 再拖进 Vercel。
- **Build failed "no index.html found"**：拖的是 `showcase/` 整个子文件夹，不是父级 project folder，不是单个文件。
- **部署后立刻出现 404**：等 30-60 秒传播。如果 2 分钟后还是 404，看 Vercel dashboard 里的 Deployment status。
- **showcase/index.html 用了占位符没有读真实 brief**：在窗口 2 粘贴："重新生成，读取真实的 briefs/*.md 文件并 embed 真实内容，不是占位符。"
- **手机端排版乱了**：回窗口 2 让 Claude 加 viewport meta tag + 基本 mobile CSS，然后在 Vercel 原项目页面重新拖 `showcase/` 上去（Vercel 会覆盖当前 deployment）。
- **Vercel UI 按钮名称和我说的不一样**：截图发给窗口 2 的 Claude 问"哪个按钮是部署/导入 folder"，Claude 能看截图。
- **误选了 Pro plan**：去 Settings → Billing → Downgrade to Hobby，立刻做，不要拖，不然下个结账周期会被收费。
- **把 prompt 粘贴到了错误的窗口**：我说要 paste 的所有代码块都要进窗口 2（folder `my-first-project`）。需要去浏览器操作的步骤（Vercel UI）在新的浏览器 tab 里做，和 Claude Code 无关。

如果真的找不到解决方法，在课程视频下面留言，我也是刚学的。

---

## 接下来怎么做

课程到这里就结束了。你有了自己的 ClaudyOS（小，但层完整），加上一个可以给别人分享的公开 URL。

课程结束后推荐的 3 步（选 1 个，不需要全做）：

1. **选你最 weak 的那一层**（来自 Step 6），然后迭代，直到满意。比如如果 skill SOP 还太泛，按你真实的工作需求来细化它。
2. **选 Step 7 里的 1 个 adaptation**（watchlist/earnings/vendor），然后自己试着构建。你用过的 pattern 都是一样的。
3. **读课程 README 里我附上的 source**，我计划在后续发一些关于 slash command / skill / sub-agent 的短文，有的话会 link 在 README 里。

之后我可能会有进阶的 member-only lesson，但说实话，你现在手里的基础，已经足够自己开始 build 自己的东西了，不需要等我。

你接下来要 build 的东西，会比 /brief 快一半，因为 pattern 已经在你手里了。

或者不知道接下来要做什么，也可以去这个绿色频道看看：https://www.youtube.com/@ลงทุนDiary

---

STOP: 有什么课程里没有解答的问题现在可以问，或者输入"课程结束"准备关闭。

---

USER: [Waits for student final question or course-end signal]

---

ACTION: When the student responds:

1. 如果输入"课程结束"或类似的说法，简短说："好，谢谢你把整门课学完了。把你的 Vercel URL 发给身边的人看看，你手里的东西是真正可以用的。" 结束，不要接着 pitch 或 upsell。
2. 如果问了和 Lesson 5 相关的问题（Vercel 问题，layer map，adaptation idea），简短如实回答。如果 scope 超出了 Lesson 5，说："那个超出了这门课的范围，留着自己探索。如果有成果，欢迎在视频下面留言分享。"
3. 如果问到了这门课没有覆盖的 pipeline/自动化层次（hook、MCP、Codex 等），如实回答："这些东西我也还在学，这门课主要覆盖基础。如果有进阶 lesson，我会发出来。" 不要 pitch 还不存在的进阶内容。
