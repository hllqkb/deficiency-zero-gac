# arXiv 投稿材料

本文件给投稿人自己看：中文说明，要粘进 arXiv 表单的字段是英文、纯 ASCII。规则都是 2026-12-05 打开 info.arxiv.org 原页面核过的，链接写在每节末尾。注册账号、接受条款、选许可证、点 Submit 都由投稿人自己做；本文件的逐屏步骤停在 Submit 之前。

## 已发布：arXiv:2612.13307（2026-12-09 核）

- 链接 https://arxiv.org/abs/2612.13307 ，v1 提交于 2026-12-08 14:50 UTC，主类 cs.LO，许可证 CC BY 4.0，Lean 源码作为附件。
- 背书人：Xiang Huang（Ripple arXiv:2607.13531 的作者，背书人页列表里有 cs.LO）。
- 没加交叉列表：提交账号只注册了 cs 组，加 math.DS、q-bio.MN 要先在账号里加 math、q-bio 组，作者定先只挂 cs.LO。
- 投的是 main 14be78f 上 CI 打的包，正文描述的是 tag v1.0（Lean 源码 8921d6b）；arXiv 编译 25 页，HTML 版没生成，不影响 PDF。
- 以后改稿要发 v2：改 `paper/main.tex`，等 `Paper` CI 出新包，在 arXiv 用户页对这篇点 Replace。

下面是投稿前的清单，留作记录。

## 0. 投稿前检查（已全部完成）

| # | 要做的事 | 谁来做 | 怎么算做完 |
|---|---|---|---|
| 1 | ~~Lean 主定理和稳定性推论合进 main，`build.yml` 在 main 上通过~~ **已完成**：8921d6b（#11 加了推论 `DZGAC.deficiency_zero_asymptotically_stable_in_class`），run 47625153174（12-06），10 条 `#print axioms` 都只有 `[propext, Classical.choice, Quot.sound]`。上一版依据是 d6de2f8 的 run 47536676505（9 条） | Lean 会话 | https://github.com/hllqkb/deficiency-zero-gac/actions/runs/47625153174 |
| 2 | ~~把正文的 `\TODO{}` 填掉~~ **已完成**（12-06）：正文 0 处 TODO | — | `paper.yml` 的 job summary 显示 TODO 为 0 |
| 3 | ~~摘要里那句 CI 的话只有第 1 条做完才能留~~ **已满足**：第 1 条有 run 链接，这句可以留 | — | — |
| 4 | ~~定作者署名和单位~~ **已完成**：Jiangtao Liu（Jiangxi Agricultural University, Nanchang, China）、Pengtao Huang（Xiamen University, Xiamen, China），不放邮箱。12-06 定为共同第一作者，顺序不变，正文用两人名字上的同一个脚注表示（见第 1 节 Authors 的说明） | 作者 | arXiv 规定不收匿名稿、单位必须是现在真实所属 |
| 5 | ~~仓库改成公开~~ **已完成**（12-06）：`hllqkb/deficiency-zero-gac` 已公开，正文引用提交 8921d6b | 作者 | arXiv 格式要求：正文里的代码链接必须指向公开仓库 |
| 6 | 每位作者通读全文（第 5.3 节对 crnt-lean 的描述（12-06 重写前是第 6.2 节）已在 7386777 的源码里逐条核过，文件和行号写进了正文） | 作者 | 作者对全部内容负责，不论内容怎么生成的 |
| 7 | ~~第 12 条做完后，把 `\draftbannertrue` 改成 `\draftbannerfalse`~~ **已完成**（12-06）：横幅已关 | 作者 | CI 会拦：横幅关了但还有 TODO 就失败 |
| 8 | 找到能背 cs.LO 的背书人（背书人页「Can endorse for」列表里要有 cs.LO，12-08 核实，见第 5 节），或由已能投 cs.LO 的合作者来提交（第 5 节；12-07 核过：只有点提交的账号需要背书） | 作者 | 收到至少一个正面背书，或改由合作者提交 |
| 9 | Pengtao Huang 同意署名。两位作者的贡献已写进正文（12-06 用户定）；他核对和读全文是否真的做完，见第 12 条 | 两位作者 | arXiv：提交人要保证所有作者同意投稿 |
| 10 | ~~投稿前再查一次 Shah–Guo 的论文有没有 arXiv 号~~ **12-07 又查了一次：还没有**（arXiv API 按标题和作者都搜不到，他们仓库 README 仍写「The arXiv version is forthcoming」），参考文献 `ShahGuo26` 照旧引仓库和提交。真正点 Submit 前再搜一次，有就换成 arXiv 号 | 作者 | arxiv.org 搜标题「A machine-checked proof of the Global Attractor Conjecture」 |
| 11 | 可选：写信请 crnt-lean 作者 Mike Arpaia 确认第 5.3 节的说法（对外联系，由作者决定，正文不提） | 作者 | — |
| 12 | ~~硬门槛~~ **已完成**（12-06）：用户在主会话说（原话）「删了，他核过了」，即 Pengtao Huang 已核完下面这些。原要求：确认 Pengtao Huang 已经实际核完第 2 节的定义（Definitions 2.1–2.3）和 `lean/DZGAC/Main.lean` 里主定理的陈述，并读完全文。论文第 4.4 节（重写前是第 4.5 节）和致谢里「P. Huang 人工核对了定义、读了全文」是按他会核写的，他没核完这两句就不成立。他也要核稳定性推论（Corollary 3.7（12-06 重写后编号是 Corollary 3.27，数学内容没动））的陈述，对照 `lean/DZGAC/StabilityDZ.lean` 里 `DZGAC.deficiency_zero_asymptotically_stable_in_class`：是类内 Lyapunov 稳定加类内收敛，范数是 Lean 的最大范数 | 两位作者 | 他本人确认核完 |
| 13 | ~~打 tag `v1.0`~~ **12-07 完成**：正文第 4.4 节、Code availability 和参考文献 `ThisRepo` 改成引用 tag v1.0（Lean 源码仍是 8921d6b 那版，没改过）；tag 打在这次改动合并后的 main 提交上并已推到 GitHub。Comments 里的 `(tag v1.0)` 现在成立 | — | `git ls-remote --tags origin v1.0` 能看到 |
| 14 | ~~请 Pengtao Huang 看 12-06 重写新写的部分~~ **12-07 完成**：用户原话「发布吧，他看了说可以」。原要求：Definitions 2.1–2.3、Theorem 1.1/2.5、Corollary 3.27（原 3.7）的数学内容没动；新写的第 2.4 节记号、第 3.1 节和第 3.3–3.4 节完整证明、Corollary 3.13、Proposition 3.26 证明、Table 1 新增行、第 4.3 节两个列表、Figure 1、第 1 节和第 5.3 节对 crnt-lean 的描述请他看。[AI 补的边界] 正文第 4.4 节「P. Huang checked the definitions」那句没有扩写成他核了全部新证明 | 两位作者 | 已完成 |
| 15 | **12-07 完成**：Pengtao Huang 的审核对照表（12-07）提的三处小改：第 1 节「Many special cases were proved」补引 Wiuf arXiv:2609.24553（`Wiuf26`）；「Status of the upstream results」加一句 OpenAI 10-05 的 *Uniform permanence in weakly reversible mass-action systems*（`OpenAIPermanence`，结论更强，本文不用）；字母 M 三处分开（Lemma 3.4 证明的 Cesàro 下标改 $q$，Theorem 3.16 后说明的平台值改 $F_0$，Corollary 3.18 证明的界改 $B_0$），第 2.4 节泛指矩阵的 $M$ 没动。只改正文，Lean 没动，所以 tag v1.0 不挪不加：正文说的「Lean 源码是 8921d6b 那版」照旧成立 | — | 这次 PR 的 Paper CI 通过、0 处 TODO |

## 1. 表单字段（可直接粘贴）

**Title**

```
Global Convergence of Weakly Reversible Deficiency Zero Mass Action Systems
```

**Authors**（12-05 定的：两位作者，按这个顺序，不写学院，不放邮箱。格式按 arXiv：名在前姓在后，单位用编号放括号里，最多写到城市和国家。arXiv 元数据没有共同第一作者的字段，这里照常写；共同一作只靠正文标题页两人名字上的同一个脚注「These authors contributed equally to this work and are joint first authors.」表示）

```
Jiangtao Liu (1), Pengtao Huang (2) ((1) Jiangxi Agricultural University, Nanchang, China, (2) Xiamen University, Xiamen, China)
```

**Abstract**（1861 字符，上限 1920；约 280 词、7 句；纯 ASCII。12-06 晚照 BitMiracle 重写：结论加形式化、出处、亏量零怎么用、Horn-Jackson 怎么收敛、接桥（complex balance 只写 crnt-lean 到 Shah-Guo 一个方向）、新意只在接桥；不提 AI。以后 Lean 代码改动后 CI 失败，就删掉最后一句里 checked by the Lean kernel 的说法）

```
We give a proof that, for every weakly reversible mass-action system of deficiency zero and every choice of positive rate constants, the stoichiometric compatibility class of each positive initial state contains exactly one positive equilibrium, a solution from that state exists for all forward time, every such solution converges to the equilibrium, and the equilibrium is asymptotically stable relative to its class, together with a Lean 4 formalization of these statements. The deficiency zero theorem of Horn, Jackson and Feinberg gives a complex-balanced equilibrium, and the global attractor theorem for complex-balanced systems, in the machine-checked form of Shah and Guo built on work of OpenAI and BitMiracle AI Lab, gives convergence. Deficiency zero enters through one linear-algebraic fact: it makes the row space of the stoichiometric matrix equal to that of the incidence matrix, so that a positive kernel vector of the weighted graph Laplacian, given by weak reversibility, is realized after rescaling on each linkage class by the monomials of a positive state. The Horn-Jackson function then decreases along trajectories and is stationary exactly at the positive equilibria, which are unique in each class, and a bounded-speed descent argument places every cluster point of a persistent trajectory among them. The formal proof connects two independent Lean libraries, crnt-lean and the Shah-Guo development, through a translation of networks that preserves weak reversibility, the stoichiometric subspace and the vector field, and carries a positive complex-balanced state from the first to the second. Only this connection is new: the mathematics is known, and crnt-lean contains the ingredients of the same conclusions in its own setting. The resulting theorems are checked by the Lean kernel and depend only on Lean's three standard axioms.
```

摘要和正文摘要一致，改摘要时两边一起改。粘贴前用下面的命令核长度和 ASCII（只读文件，不编译）：

```bash
tr -d '\n' < abstract.txt | wc -c; LC_ALL=C grep -n '[^ -~]' abstract.txt || echo ascii-ok
```

**Comments**（页数从 `paper.yml` 的 job summary 抄，12-07 是 25 页；tag v1.0 12-07 已打；不加 AI 的说明，AI 使用写在正文末尾那段小字里）

```
25 pages, 1 figure, 1 table. Lean 4 source code is included as ancillary files and is available at https://github.com/hllqkb/deficiency-zero-gac (tag v1.0)
```

**MSC-class**（没变）

```
34D23 (Primary); 37N25, 92C45, 80A30, 68V20 (Secondary)
```

**ACM-class**（只用于 cs 类投稿；多个用分号加空格隔开，本文只填一个）

```
F.4.1
```

**Report-no / Journal-ref / DOI**：都留空（没有发表信息）。

## 2. 分类（12-06 改：主类 math.DS 改成 cs.LO）

- **主类 cs.LO**（Logic in Computer Science）。分类说明原文开头："Covers all aspects of logic in computer science"，列了 program verification，并说大致包括 ACM F.4.1 等。本文是用 Lean 做的机器校验证明，贡献在接桥和形式化。
- **交叉列表 math.DS**（Dynamical Systems，"Dynamics of differential equations and flows"）：主定理是常微分方程组的全局收敛和稳定性。
- **交叉列表 q-bio.MN**（Molecular Networks，"Gene regulation, signal transduction, proteomics, metabolomics, gene and enzymatic networks"）：化学反应网络。
- 为什么改：正文自己写「We do not claim new mathematics」「a short deduction from known results」，挂 math.DS 主类容易被套「很短的文章」或转类；同方向的 BitMiracle arXiv:2610.30808 和 Ripple arXiv:2607.13531 都是 cs.LO 主类，BitMiracle 也是交叉 math.DS 和 q-bio.MN。
- 交叉列表两个是上限：arXiv 原话 "It is rarely appropriate to add more than one or two cross-lists"，乱加会被删。原来的 math.LO 去掉。
- 背书按主类所在的背书域算（见第 5 节）；交叉列表要不要另外背书，帮助页没写，以投稿页面提示为准。

来源：arxiv.org/category_taxonomy，info.arxiv.org/help/cross.html（12-06 核过）

## 3. MSC 怎么定的（AMS MSC2020 页面核过）

| 代码 | MSC2020 原文 | 为什么用 |
|---|---|---|
| 34D23 | Global stability of solutions to ordinary differential equations | 主定理就是全局稳定性（收敛），放主类 |
| 37N25 | Dynamical systems in biology | 反应网络动力学；BitMiracle 用它做主类 |
| 92C45 | Kinetics in biochemical problems | 质量作用动力学 |
| 80A30 | Chemical kinetics in thermodynamics and heat transfer | 两篇上游都用了，可删 |
| 68V20 | Formalization of mathematics in connection with theorem provers | 本文就是形式化 |

没用 68V15（Theorem proving: automated and interactive theorem provers, deduction, resolution）：它讲证明器本身，本文是用证明器形式化数学，68V20 更准；两篇上游也都用 68V20。原来建议的 34D23、37N25、92C45 保留。主类改 cs.LO 后 MSC 不动（arXiv 的 MSC-class 字段不限主类）。

ACM 用 1998 版分类（arXiv 帮助页链的就是这版）：F.4.1 Mathematical Logic，下面有 Mechanical theorem proving 一项；cs.LO 的说明里点名包括 F.4.1。BitMiracle 那篇填了 F.4.1; G.1.7，G.1.7 是常微分方程数值解，本文没有数值内容，不用。

来源：mathscinet.ams.org/mathscinet/msc/msc2020.html（34Dxx、37Nxx、92Cxx、80Axx、68Vxx 各页）

## 4. 源文件包和 anc/ 附件

**用 CI 产物，不在本机编译。** 每次 `paper/`、`lean/`、`LICENSE`、`NOTICE` 或 `paper.yml` 有推送，`paper.yml` 都会：

1. 用 pdflatex（TeX Live 2025，arXiv 现在用的版本）编 `paper/main.tex`，有未定义的引用就失败；
2. 打包 `arxiv-submission.tar.gz`：根目录只有 `main.tex`，`anc/` 里是 `lean/` 下所有 `.lean`、`.json`、`.md`、`lean-toolchain`，加 `LICENSE`、`NOTICE`、`README.md`、`SOURCE_MAP.md`、`PAPER_MAPPING.md`（12-06 加：论文第 4.3 节引用它，逐条写每个声明的文件和行号）；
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
rm -rf /tmp/arxiv && mkdir -p /tmp/arxiv/anc && cp paper/main.tex /tmp/arxiv/ && git ls-files lean | grep -E '\.lean$|\.json$|\.md$|lean-toolchain$' | while read -r f; do mkdir -p "/tmp/arxiv/anc/$(dirname "$f")"; cp "$f" "/tmp/arxiv/anc/$f"; done && cp LICENSE NOTICE README.md docs/SOURCE_MAP.md docs/PAPER_MAPPING.md /tmp/arxiv/anc/ && tar -C /tmp/arxiv -czf arxiv-submission.tar.gz main.tex anc
```

来源：info.arxiv.org/help/ancillary_files.html，info.arxiv.org/help/00README.html，info.arxiv.org/help/submit/index.html

## 5. 背书（12-06 改成 cs 方向）

规则（info.arxiv.org/help/endorsement.html，12-06 核过）：

- 第一次投稿、或第一次投一个新类别，要先被背书。2026-01-21 起所有学科都这样（arXiv 博客公告）。
- 背书域：帮助页原话是大多数一级学科（例子写了 hep-th、cond-mat、q-bio）各是一个背书域，物理例外；没点名 cs。~~按这句推断 cs 是一个背书域。~~ **12-08 更正：这个推断不成立。** 登录后看「Which authors of this paper are endorsers?」页面，每个背书人后面按子类列出能背哪些类别：Ripple 作者 Xiang Huang 写「Can endorse for cs.CC, cs.ET, cs.FL, cs.GT, cs.IT, math.IT, cs.LO, cs.DC」；只在 cs.CV、cs.LG 发论文的作者写「Can endorse for cs.CV, cs.LG」，没有 cs.LO。所以本文主类 cs.LO，背书人页的列表里必须有 cs.LO。
- 背书人必须在相应类别发过一定数量的论文，具体几篇帮助页没写；**只算 3 个月到 5 年前提交的**，还要在 arXiv 上登记为这些论文的作者。是否够格以背书人页为准。
- 背书不是审稿，但背书人应当认识你或看过要投的稿子，看稿子是否适合该类别。至少要一个正面背书。
- 有学校邮箱且认领过自己的论文，才可能免背书；本科生第一次投稿基本要找人背书。

步骤：

1. 登录 arXiv，开始新投稿，选主类 cs.LO，走到要求背书那一步；
2. 查邮箱里的背书请求邮件，里面有给背书人的链接和 6 位背书码；
3. 找背书人：在 cs.LO 类论文的摘要页底部点「Which authors of this paper are endorsers?」，看谁的「Can endorse for」列表里有 cs.LO；邮箱在摘要页 Submission history 下面或论文正文里；
4. 给合适的人发背书请求邮件，附稿子；不要群发，也不要反复催同一个人；
5. 有导师或认识的老师、同学在 arXiv cs 类发过文章的，优先找他们（arXiv 原话建议研究生找导师）。

**只有点提交的那个账号需要背书（12-07 核 info.arxiv.org/help/endorsement.html）。** 原话："arXiv requires that users be endorsed before submitting their first paper to arXiv or a new category"，背书挂在账号上，不挂在论文上；合作者不需要各自有背书，作者列表照常填两人、顺序不变。所以最省事的路是让已经能在计算机类投稿的合作者来提交。自动背书只有一条路：学校邮箱，加上认领过一篇合作者投的论文；刘江涛在 arXiv 上还没有论文，这条走不通。

**BitMiracle 那篇怎么过的（12-07 逐篇查 arXiv 摘要页的 Submission history）。** 提交人账号名是 Haoran Lv。arXiv 上署名有 Haoran Lv 的论文共 17 篇，除这篇外 16 篇的提交人都是别的合作者；核了其中 6 篇的作者单位，分别是广东工业大学（2 篇，同一学号）、同济、哈工大、东北大学、Amazon，至少 5 个不同的人。所以这个账号投 BitMiracle 之前没在 arXiv 提交过论文，第一次投同样要过背书：要么有人给它背书，要么走「学校邮箱加认领一篇合作者投的论文」的自动背书。走的哪条、背书人是谁，arXiv 不公开，查不到；「Which authors of this paper are endorsers?」页面要登录才能看。（12-07 早些时候写过「同名作者早有 cs 背书、所以不用另找」，查实不成立，已改。）

找人的顺序（草稿在 wiki `archive/files/2026-12-06-paper-arxiv-drafts.md`）：

1. 先问 Pengtao Huang 本人有没有 arXiv 计算机类论文、账号是否已在计算机类有背书。有的话由他登录提交，就不用找背书人（他是共同一作，作者顺序照填）。
2. Pengtao Huang 实验室的老师或同学里，近 5 年（且 3 个月以前）在 arXiv cs 类发过文章的人。
3. ~~刘江涛工作单位里在 arXiv 计算机类（如 cs.CV、cs.GR）发过论文的同事。~~ **12-08 查过，走不通**：同事的论文都在 cs.CV、cs.GR 等类。实习生里核了 9 位，能背的 4 位列表里都没有 cs.LO。只有改主类才能用这条路，用户 12-08 定照旧投 cs.LO。
4. Ripple arXiv:2607.13531（主类 cs.LO，2026-07 提交，已满 3 个月）的作者 H.-L. Chen、X. Huang：做化学反应网络计算的 Lean 形式化，和本文最近，本文引了。
5. 其他在 cs.LO 发过 Lean 形式化文章的作者，按摘要页「Which authors of this paper are endorsers?」核资格后再找。
6. **不能靠 BitMiracle arXiv:2610.30808**：它 2026-10-22 提交，到 12-06 不满 3 个月，按规则不算数。作者里只有同名的 Haoran Lv 另有 cs 文章，是不是同一人查不到；要找他，也得他另有满 3 个月的 cs 文章，并在摘要页核过资格。

原来按 math.DS 列的 Craciun（arXiv:1501.02860，math.DS）和 arXiv:2611.36789（math.PR，2026-11 提交）是数学域，主类改 cs.LO 后不能用来背书。

来源：info.arxiv.org/help/endorsement.html，blog.arxiv.org/2026/01/21/attention-authors-updated-endorsement-policy/

## 6. 风险（照实写）

1. **第一次投稿必须有背书人。** 找不到背书人就投不了。见第 5 节。
2. **内容类型页把「本科生或高中生研究」（Undergraduate or high school research）和「很短的文章」（Very short work）列在「通常不收」里。** 同页还写：本科或硕士阶段的研究者投稿前应先咨询导师。本文数学部分是经典推论；12-06 主类改成 cs.LO、加了稳定性推论，把文章定位成形式化工作，「很短的文章」这条的风险比挂 math.DS 低，但本科生那条还在。被拒的话会被退回或转类，不影响以后投稿。
3. **cs.LO 的审核人可能认为本文偏数学，转到 math.DS。** 同方向的 BitMiracle、Ripple 都挂在 cs.LO 没被转，但不保证。转类不算拒稿；转到 math 后背书要不要重新找，以 arXiv 通知为准。
4. **AI 使用。** arXiv 要求在文中说明用了生成式 AI。12-06 用户要求删掉致谢一节（原话「这个又是什么鬼，删了」），致谢整节已删，只在正文末尾、参考文献前留两句小字：Lean 代码和初稿是用 Claude 写的，作者核了定义和陈述、证明靠 Lean 内核、对全部内容负责。这两句是 arXiv 规定必须有的，不能再删。上游库的出处都在正文和参考文献里。
5. **每人每月最多投 2 篇、同时最多 3 篇在处理中**（2026-10-01 起，arXiv 博客）。
6. **代码链接必须指向公开仓库**（格式要求页原文："Links to code or data sets must resolve to a publicly available repository"）。仓库 12-06 已公开，这条已满足。
7. **Lean 校验以 main 上的 CI 为准。** 现在的依据是 8921d6b 的 run 47625153174；以后 Lean 代码有改动，要重新看 main 上最新的 run，失败就撤回正文和摘要里「校验通过」的说法。没有跑独立的内核重放（leanchecker），正文照实写了。
8. **新意很窄，审稿人或审核员可能据此质疑。** 12-06 codex 两轮复审查出：crnt-lean 在我们引用的同一提交 7386777 里已经有复平衡系统从任意正初值出发解存在（`omegaLimit_relEntropy_const_of_absorbed`，ExistenceDynamical.lean:59）、类内每条正解收敛（`complexBalanced_trajectory_converges`，GlobalAttractorTheorem.lean:1725，公理在 test/FieldMapAudit.lean:2153 有记录）、类内唯一（:1767），测试文件里还有把存在和收敛合成一条的定理（test/SemanticCorrespondence.lean:11）。和亏量零定理组合起来，主定理四个结论在 crnt-lean 里都推得出，只是没写成一条定理。旧稿说「没人做过」「例 5.3 把主定理和 crnt-lean 区分开」都不成立，第 1 节和第 5.3 节已改成照实写：新意只剩接桥、以及在 OpenAI/Shah–Guo 的表示下陈述同一结论（收敛部分走 Shah–Guo 的证明，和 crnt-lean 的证明独立）。投不投、怎么定位要作者定。
9. **许可证一旦选定不能改。**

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
6. **类别**：主类 cs.LO；交叉列表加 math.DS 和 q-bio.MN。若提示需要背书，按第 5 节走，背书下来前停在这里。
7. **Prepare Files**：点 Choose File，上传 `arxiv-submission.tar.gz`（不能拖拽）。上传后列出文件，`anc/` 下应是 Lean 源码。
8. 点 **Check Files**：确认自动识别的编译器是 **pdflatex**、顶层 TeX 文件是 **main.tex**；看 Auto-detected Notes，不要删 `anc/` 里的文件。
9. 点 **Accept and Continue**，弹窗确认要删的文件（应该没有）。
10. **编译结果页**：编译成功就点 Preview 看 PDF，逐页核对（红色 TODO 和草稿横幅都不应出现）；失败就看日志。
11. 点 **Continue** 进 **Metadata**：按第 1 节粘贴 Title、Authors、Abstract、Comments；MSC-class 和 ACM-class 填第 1 节那两行；其余留空。字段只收 ASCII，别从 PDF 里复制（弯引号、长破折号、fi 连字会报 Bad character）。
12. **Preview / 核对页**：再看一遍元数据和 PDF。
13. **所有作者同意署名、读过全文。** arXiv 元数据说明原文："It is the responsibility of the submitter to ensure that all authors consent to the article being submitted." 提交人要确认 Pengtao Huang 同意署名，并且第 0 节第 12 条（他核完定义、主定理和稳定性推论的陈述、全文）和第 13 条（tag v1.0）已经做完，之后才能点提交。
14. **停在这里。** 最后一步「Submit」由作者本人点。美东时间工作日 14:00 前提交，一般当天 20:00（美东）公开；周五周六不公告。提交后、公开前发现问题，可以在用户页点 Unsubmit 撤回修改。

来源：info.arxiv.org/help/submit/index.html，info.arxiv.org/help/prep.html，info.arxiv.org/help/availability.html
