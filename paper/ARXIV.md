# arXiv 投稿材料

本文件给投稿人自己看：中文说明，要粘进 arXiv 表单的字段是英文、纯 ASCII。规则都是 2026-12-05 打开 info.arxiv.org 原页面核过的，链接写在每节末尾。注册账号、接受条款、选许可证、点 Submit 都由投稿人自己做；本文件的逐屏步骤停在 Submit 之前。

## 0. 现在能不能投：不能，先做完这些

| # | 要做的事 | 谁来做 | 怎么算做完 |
|---|---|---|---|
| 1 | ~~Lean 主定理合进 main，`build.yml` 在 main 上通过~~ **已完成**：d6de2f8，run 47536676505（12-05 15:36 UTC），9 条 `#print axioms` 都只有 `[propext, Classical.choice, Quot.sound]` | Lean 会话 | https://github.com/hllqkb/deficiency-zero-gac/actions/runs/47536676505 |
| 2 | ~~把正文的 `\TODO{}` 填掉~~ **已完成**（12-06）：正文 0 处 TODO | — | `paper.yml` 的 job summary 显示 TODO 为 0 |
| 3 | ~~摘要里那句 CI 的话只有第 1 条做完才能留~~ **已满足**：第 1 条有 run 链接，这句可以留 | — | — |
| 4 | ~~定作者署名和单位~~ **已完成**：Jiangtao Liu（Jiangxi Agricultural University, Nanchang, China）、Pengtao Huang（Xiamen University, Xiamen, China），不放邮箱 | 作者 | arXiv 规定不收匿名稿、单位必须是现在真实所属 |
| 5 | ~~仓库改成公开~~ **已完成**（12-06）：`hllqkb/deficiency-zero-gac` 已公开，正文引用提交 d6de2f8 | 作者 | arXiv 格式要求：正文里的代码链接必须指向公开仓库 |
| 6 | 每位作者通读全文（第 6.2 节对 crnt-lean 的描述已在 7386777 的源码里逐条核过，文件和行号写进了正文） | 作者 | 作者对全部内容负责，不论内容怎么生成的 |
| 7 | 第 12 条做完后，把 `\draftbannertrue` 改成 `\draftbannerfalse`（现在的横幅写着「投稿前 P. Huang 要完成核对」） | 作者 | CI 会拦：横幅关了但还有 TODO 就失败 |
| 8 | 找到背书人（第 5 节） | 作者 | 收到至少一个正面背书 |
| 9 | Pengtao Huang 同意署名。两位作者的贡献已写进正文（12-06 用户定）；他核对和读全文是否真的做完，见第 12 条 | 两位作者 | arXiv：提交人要保证所有作者同意投稿 |
| 10 | 投稿前再查一次 Shah–Guo 的论文有没有 arXiv 号（12-06 按标题和作者都没搜到），有就把参考文献 `ShahGuo26` 换成 arXiv 号 | 作者 | arxiv.org 搜标题「A machine-checked proof of the Global Attractor Conjecture」 |
| 11 | 可选：写信请 crnt-lean 作者 Mike Arpaia 确认第 6.2 节的说法（对外联系，由作者决定，正文不提） | 作者 | — |
| 12 | **硬门槛，没做完不提交**：确认 Pengtao Huang 已经实际核完第 2 节的定义（Definitions 2.1–2.3）和 `lean/DZGAC/Main.lean` 里主定理的陈述，并读完全文。论文第 4.4 节和致谢里「P. Huang 人工核对了定义、读了全文」是按他会核写的，他没核完这两句就不成立 | 两位作者 | 他本人确认核完 |

## 1. 表单字段（可直接粘贴）

**Title**

```
Global convergence of weakly reversible deficiency-zero mass-action systems: an end-to-end machine-checked proof
```

**Authors**（12-05 定的：两位作者，按这个顺序，不写学院，不放邮箱。格式按 arXiv：名在前姓在后，单位用编号放括号里，最多写到城市和国家）

```
Jiangtao Liu (1), Pengtao Huang (2) ((1) Jiangxi Agricultural University, Nanchang, China, (2) Xiamen University, Xiamen, China)
```

**Abstract**（1897 字符，上限 1920；纯 ASCII。原来标 PENDING 的那句已有 main 上的 CI 记录支撑，可以留；以后 Lean 代码改动后 CI 失败就删掉它，删掉后 1775 字符）

```
We give a Lean 4 proof that every weakly reversible mass-action system of deficiency zero, for every choice of positive rate constants, has exactly one positive equilibrium in each positive stoichiometric compatibility class, and that from every positive initial state a solution exists for all forward time and every such solution converges to that equilibrium. Mathematically this is a known consequence of two results: the deficiency zero theorem of Horn, Jackson and Feinberg, which makes every such system complex balanced, and the global attractor theorem for complex-balanced systems. Both have recently been formalized in Lean, in independent libraries that use different definitions of reaction networks, rate constants and complex balance. The crnt-lean library proves the existence part of the deficiency zero theorem, and the development of Shah and Guo, built on formalizations by BitMiracle AI Lab and OpenAI, proves global convergence for complex-balanced systems. Our contribution is the bridge between the two libraries and the resulting single theorem, whose only hypotheses are weak reversibility, deficiency zero and positivity of the rates. The bridge views each network of the Shah-Guo development as a crnt-lean network with the same reactions, and shows that the two libraries' notions of weak reversibility, mass-action vector field, stoichiometric subspace and complex balance agree under this identification. The main theorem builds from a clean checkout in continuous integration and depends only on Lean's three standard axioms. To our knowledge no earlier formal development proves, for all weakly reversible deficiency-zero networks, both global existence of positive solutions and their convergence; we list the searches behind this statement. The proof relies on the upstream formalization of boundedness and persistence, which we check only through Lean's kernel.
```

原 PENDING 的句子是：`The main theorem builds from a clean checkout in continuous integration and depends only on Lean's three standard axioms.`

摘要和正文摘要一致；正文里这句现在是红色 TODO。改摘要时两边一起改，粘贴前用下面的命令核长度和 ASCII（只读文件，不编译）：

```bash
tr -d '\n' < abstract.txt | wc -c; LC_ALL=C grep -n '[^ -~]' abstract.txt || echo ascii-ok
```

**Comments**（页数从 `paper.yml` 的 job summary 抄；URL 后面要留空格再接句号）

```
NN pages, 1 table. Lean 4 source code is included as ancillary files and is available at https://github.com/hllqkb/deficiency-zero-gac
```

**MSC-class**

```
34D23 (Primary); 37N25, 92C45, 80A30, 68V20 (Secondary)
```

**Report-no / Journal-ref / DOI / ACM-class**：都留空（ACM-class 只用于 cs 主类；没有发表信息）。

## 2. 分类

- **主类 math.DS**（Dynamical Systems）。分类说明："Dynamics of differential equations and flows, ..."。主定理是常微分方程组的全局收敛。
- **交叉列表 math.LO**（Logic）。分类说明原文："Logic, set theory, point-set topology, formal mathematics"，写了 formal mathematics。
- 可选第二个交叉列表：cs.LO 或 q-bio.MN（BitMiracle 那篇 2610.30808 是 cs.LO 主类、交叉 math.DS 和 q-bio.MN）。arXiv 说「很少有必要加一两个以上的交叉列表」，乱加会被删，建议最多加一个，先只加 math.LO。
- 背书按主类所在的领域算（数学是一个背书域），交叉列表一般不用另外背书；以投稿页面提示为准。

来源：arxiv.org/category_taxonomy，info.arxiv.org/help/cross.html

## 3. MSC 怎么定的（AMS MSC2020 页面核过）

| 代码 | MSC2020 原文 | 为什么用 |
|---|---|---|
| 34D23 | Global stability of solutions to ordinary differential equations | 主定理就是全局稳定性（收敛），放主类 |
| 37N25 | Dynamical systems in biology | 反应网络动力学；BitMiracle 用它做主类 |
| 92C45 | Kinetics in biochemical problems | 质量作用动力学 |
| 80A30 | Chemical kinetics in thermodynamics and heat transfer | 两篇上游都用了，可删 |
| 68V20 | Formalization of mathematics in connection with theorem provers | 本文就是形式化 |

没用 68V15（Theorem proving: automated and interactive theorem provers, deduction, resolution）：它讲证明器本身，本文是用证明器形式化数学，68V20 更准；两篇上游也都用 68V20。原来建议的 34D23、37N25、92C45 保留。

来源：mathscinet.ams.org/mathscinet/msc/msc2020.html（34Dxx、37Nxx、92Cxx、80Axx、68Vxx 各页）

## 4. 源文件包和 anc/ 附件

**用 CI 产物，不在本机编译。** 每次 `paper/`、`lean/`、`LICENSE`、`NOTICE` 或 `paper.yml` 有推送，`paper.yml` 都会：

1. 用 pdflatex（TeX Live 2025，arXiv 现在用的版本）编 `paper/main.tex`，有未定义的引用就失败；
2. 打包 `arxiv-submission.tar.gz`：根目录只有 `main.tex`，`anc/` 里是 `lean/` 下所有 `.lean`、`.json`、`.md`、`lean-toolchain`，加 `LICENSE`、`NOTICE`、`README.md`、`SOURCE_MAP.md`；
3. 把 PDF 传成 artifact `paper-pdf`，把包传成 artifact `arxiv-source`，包内文件清单写在 job summary。

下载：Actions → 选最新一次 Paper run → 页面底部 Artifacts → `arxiv-source`（GitHub 下下来是外面套了一层 zip，解开得到 `arxiv-submission.tar.gz`，上传这个 tar.gz）。

arXiv 对附件的规定（都核过）：

- 附件放在包根目录的 `anc/` 里，只有 TeX/PDFLaTeX 源码投稿支持附件，纯 PDF 投稿不支持。
- `anc/` 里不能放 TeX 文件。
- 代码里不要有指向 `anc/` 目录的路径（发布后链接可能失效）。
- `anc/` 里的全文不进搜索索引。
- 附件跟着版本走，不能单独改；换附件要发新版本。
- 不要手写 `00README.json`：arXiv 说投稿时自动生成，「不需要也不建议」手写。上传后在 Check Files 那步确认编译器识别成 pdflatex、顶层文件是 `main.tex`。

手动打包的等价命令（只是打包，不编译；在仓库根目录跑）：

```bash
rm -rf /tmp/arxiv && mkdir -p /tmp/arxiv/anc && cp paper/main.tex /tmp/arxiv/ && git ls-files lean | grep -E '\.lean$|\.json$|\.md$|lean-toolchain$' | while read -r f; do mkdir -p "/tmp/arxiv/anc/$(dirname "$f")"; cp "$f" "/tmp/arxiv/anc/$f"; done && cp LICENSE NOTICE README.md docs/SOURCE_MAP.md /tmp/arxiv/anc/ && tar -C /tmp/arxiv -czf arxiv-submission.tar.gz main.tex anc
```

来源：info.arxiv.org/help/ancillary_files.html，info.arxiv.org/help/00README.html，info.arxiv.org/help/submit/index.html

## 5. 背书

规则：

- 第一次投稿、或第一次投一个新类别，要先被背书。2026-01-21 起所有学科都这样；数学 2025-12-10 起只靠学校邮箱不再自动通过（arXiv 博客两篇公告）。
- 有学校邮箱且认领过自己的论文，才可能免背书；本科生第一次投稿基本要找人背书。
- 背书人必须在同一背书域（数学）发过一定数量的论文，只算 3 个月到 5 年前提交的。
- 背书不是审稿，但背书人应当认识你或看过要投的稿子，看稿子是否适合该类别。至少要一个正面背书。

步骤：

1. 登录 arXiv，开始新投稿，选主类 math.DS，走到要求背书那一步；
2. 查邮箱里的背书请求邮件，里面有给背书人的链接和 6 位背书码；
3. 找背书人：在本文引用的 arXiv 论文的摘要页底部点「Which authors of this paper are endorsers?」，看谁能给 math 背书；邮箱在摘要页 Submission history 下面或论文正文里；
4. 给合适的人发背书请求邮件，可以附 ORCID 或稿子；不要群发，也不要反复催同一个人；
5. 有导师或系里在 arXiv 发数学文章的老师，优先找他们（arXiv 原话建议研究生找导师）。

本文引用的、可以去查背书人的 arXiv 论文：arXiv:1501.02860（Craciun，math.DS），arXiv:2610.30808（BitMiracle），arXiv:2611.36789，arXiv:2607.13531。Shah–Guo 的稿子出 arXiv 号后也可以查。

来源：info.arxiv.org/help/endorsement.html，blog.arxiv.org/2026/01/21/attention-authors-updated-endorsement-policy/，blog.arxiv.org/arxiv/2025/12/10/updated-endorsement-policy-for-arxiv-mathematics

## 6. 风险（照实写）

1. **第一次投稿必须有背书人。** 找不到背书人就投不了。见第 5 节。
2. **内容类型页把「本科生或高中生研究」（Undergraduate or high school research）和「很短的文章」（Very short work）列在「通常不收」里。** 同页还写：本科或硕士阶段的研究者投稿前应先咨询导师。本文数学部分是经典推论，正文约十几页，属于这两条都可能被套上的情况；新意只在形式化和接桥。被拒的话会被退回或转类，不影响以后投稿。
3. **AI 使用。** arXiv 要求在文中说明用了生成式 AI（本文致谢一节已写，作者要核实并补全）；AI 不能署名；每个署名作者对全部内容负责，包括 AI 写错的。2026-05 TechCrunch 报道 arXiv 会对「让 AI 做全部工作」的作者禁投一年，但 arXiv 官方的 moderation、code of conduct 页面上没找到原文，以官方页面为准。
4. **每人每月最多投 2 篇、同时最多 3 篇在处理中**（2026-10-01 起，arXiv 博客）。
5. **代码链接必须指向公开仓库**（格式要求页原文："Links to code or data sets must resolve to a publicly available repository"）。仓库 12-06 已公开，这条已满足。
6. **Lean 校验以 main 上的 CI 为准。** 现在的依据是 d6de2f8 的 run 47536676505；以后 Lean 代码有改动，要重新看 main 上最新的 run，失败就撤回正文和摘要里「校验通过」的说法。没有跑独立的内核重放（leanchecker），正文照实写了。
7. **对 crnt-lean 的描述可能有争议。** 第 6.2 节说 crnt-lean 自带的全局吸引子定理是对整个 ℝ^d 上的全局流量化的，A ⇌ 2A 这类网络上是空话。这是读源码得出的，已在 7386777 上逐条核过、正文写了文件和行号；要不要再写信请作者确认见第 0 节第 11 条。
8. **许可证一旦选定不能改。**

来源：info.arxiv.org/help/policies/content-types.html，info.arxiv.org/help/moderation/index.html，info.arxiv.org/help/policies/format_requirements.html，blog.arxiv.org/2026/10/01/updated-rate-limit-policy/，info.arxiv.org/help/license/index.html

## 7. 许可证怎么选

arXiv 提供 6 种，选了不能改：

| 选项 | 意思 |
|---|---|
| CC BY 4.0 | 署名即可任意使用，含商用。arXiv 鼓励宽松许可；很多期刊接受 CC BY 预印本 |
| CC BY-SA 4.0 | 同上，但改编作品要用同样许可 |
| CC BY-NC-SA 4.0 | 非商用、署名、相同方式共享 |
| CC BY-NC-ND 4.0 | 非商用、署名、不许改编 |
| arXiv.org perpetual, non-exclusive license 1.0 | 只授权 arXiv 分发，别人再用要另外问；想投期刊又不确定期刊政策时最保守 |
| CC0 1.0 | 放弃版权进公有领域；和很多期刊的版权转让冲突 |

建议：不打算投期刊、想让人随便用，选 CC BY 4.0；打算投期刊但没查过期刊政策，选 arXiv 默认许可。由作者决定。代码本身的许可证（Apache-2.0）不受影响。

来源：info.arxiv.org/help/license/index.html

## 8. 逐屏操作（停在 Submit 之前）

按 2026-12-05 的帮助页整理；帮助页只详细写了文件那几屏，其余屏的名字以实际页面为准。

1. **注册和登录**（作者自己做）：arxiv.org → Register。有学校邮箱就用学校邮箱，能加快背书。
2. 登录后在用户页点 **START NEW SUBMISSION**。
3. **核对个人信息、作者身份**：选自己是作者（不是代他人投稿）。
4. **许可证**：按第 7 节选（作者自己选，选了不能改）。
5. **投稿协议和政策**：阅读并勾选同意（作者自己做，本文件不替你同意）。
6. **类别**：主类 math.DS；交叉列表加 math.LO。若提示需要背书，按第 5 节走，背书下来前停在这里。
7. **Prepare Files**：点 Choose File，上传 `arxiv-submission.tar.gz`（不能拖拽）。上传后列出文件，`anc/` 下应是 Lean 源码。
8. 点 **Check Files**：确认自动识别的编译器是 **pdflatex**、顶层 TeX 文件是 **main.tex**；看 Auto-detected Notes，不要删 `anc/` 里的文件。
9. 点 **Accept and Continue**，弹窗确认要删的文件（应该没有）。
10. **编译结果页**：编译成功就点 Preview 看 PDF，逐页核对（红色 TODO 和草稿横幅都不应出现）；失败就看日志。
11. 点 **Continue** 进 **Metadata**：按第 1 节粘贴 Title、Authors、Abstract、Comments；MSC-class 填第 1 节那行；其余留空。字段只收 ASCII，别从 PDF 里复制（弯引号、长破折号、fi 连字会报 Bad character）。
12. **Preview / 核对页**：再看一遍元数据和 PDF。
13. **所有作者同意署名、读过全文。** arXiv 元数据说明原文："It is the responsibility of the submitter to ensure that all authors consent to the article being submitted." 提交人（第一作者）要确认 Pengtao Huang 同意署名，并且第 0 节第 12 条（他核完定义、主定理陈述和全文）已经做完，之后才能点提交。
14. **停在这里。** 最后一步「Submit」由作者本人点。美东时间工作日 14:00 前提交，一般当天 20:00（美东）公开；周五周六不公告。提交后、公开前发现问题，可以在用户页点 Unsubmit 撤回修改。

来源：info.arxiv.org/help/submit/index.html，info.arxiv.org/help/prep.html，info.arxiv.org/help/availability.html
