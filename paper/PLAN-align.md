# 对齐 BitMiracle arXiv:2610.30808 的重写方案（2026-12-06）

依据：逐节读了 arxiv.org/html/2610.30808v1 全文（约 1.1 万词，下称 BM），对照 main aeecf3e 的 `paper/main.tex`（约 7200 词，14 页）、`lean/` 和两个上游的源码（crnt-lean `7386777`，Shah–Guo `b86bb99`）。

## 1. 差在哪

| 项 | BM | 我们现在 | 改法 |
|---|---|---|---|
| 标题 | 8 词，直接写定理：Global Convergence of Detailed Balanced Mass Action Systems | 先写论文类型 A machine-checked proof of ...，像软件说明 | 改成直接写定理，不带 Lean、machine-checked |
| 摘要 | 6 句约 235 词：结论加形式化、persistence 出处、唯一性怎么来、LaSalle 怎么替、route 和内核校验、AI | 一句结论后大半在讲两个库和接桥 | 6 句：结论加形式化、出处、亏量零怎么用、Horn–Jackson 怎么收敛、接桥、新意和公理；不写 AI |
| 引言 | 背景、Theorem 1.1、Contributions 3 条、Relation to previous work、Proof strategy and organization | 有，但 Contributions 4 条偏工程，没有 Relation to previous work | 按 BM 五段重排 |
| 第 2 节 | 定义、可逆性、记号三小节 | 定义和主定理 | 定义原样保留，加一小节矩阵记号（第 3.1 节要用） |
| 第 3 节证明 | 约 6000 词，自包含：重写 OpenAI 证明约 4800 词 + Horn–Jackson 论证约 1200 词，每个引理都有完整证明 | 约 1500 词：亏量零到复平衡只有 8 行梗概，复平衡到收敛只引 Shah–Guo 一句话 | 两个上游证明都写成完整的数学证明，跟着 Lean 证明走；OpenAI 的 persistence 只陈述加思路段（BM 第 3.1 节已有完整书面证明，不重抄） |
| 第 4 节 Lean | Scope、Formal statement、Correspondence（23 行表、与正文不同之处、未形式化）、Verification（钉死哈希、命令、公理、扫 sorry 等） | 有对照表 13 行，没有「与正文不同之处」，「未形式化」散在别处 | 照 BM 四小节；表扩到 20 多行，正文每个编号结果都对到 Lean 声明 |
| 第 5 节 | Examples and Discussion 七小节 | Examples、Discussion 分两节 | 合成 Examples and Discussion |
| 图表 | 1 图 1 表 | 0 图 1 表 | 加 1 张 TikZ 证明结构图（不用本机跑数值） |
| AI | 摘要、引言、5.7、致谢、Comments 五处 | 参考文献前两句小字 | 不学，两句小字原样留 |

## 2. 标题（三个候选，用第 1 个）

1. **Global Convergence of Weakly Reversible Deficiency Zero Mass Action Systems**（推荐，10 词，和 BM 同格式，两个假设都在标题里）
2. Global Stability of Weakly Reversible Deficiency Zero Mass Action Systems（把稳定性推论也包进去；和 Lean 主定理名 `deficiency_zero_global_stability` 一致）
3. Global Convergence and Stability of Weakly Reversible Deficiency Zero Mass Action Systems（最全，12 词偏长）

不用 8 词的 Global Convergence of Deficiency Zero Mass Action Systems：去掉弱可逆就错了（A → B 亏量为零但不收敛到正平衡点）。标题照 BM 不加连字符；正文仍写 mass-action、deficiency-zero。中文 PDF 名改成 `Liu-Huang-2026-弱可逆亏量零质量作用系统的全局收敛.pdf`。

## 3. 摘要（6 句，约 230 词，纯 ASCII，不提 AI）

1. 结论加形式化：弱可逆、亏量零、任意正速率，每个正相容类恰有一个正平衡点，正轨道全时存在并收敛，平衡点类内渐近稳定；给出完整证明和 Lean 4 形式化。
2. 出处：各部分是经典结果，存在复平衡态是 Horn、Jackson、Feinberg 的亏量零定理，复平衡系统全局收敛用 Shah–Guo 的机器校验版本，后者建在 OpenAI 的有界性和持久性定理、BitMiracle 的细致平衡论证上。
3. 亏量零怎么用：亏量零让化学计量矩阵和关联矩阵行空间相等，于是弱可逆给出的加权图 Laplacian 正核向量能由某个正状态实现。
4. 收敛怎么来：Horn–Jackson 函数沿轨道下降，导数为零恰在平衡点，平衡点是参数在化学计量子空间正交补里的指数族，有界速度下降论证把持久轨道的每个聚点放进这个族。
5. 接桥：形式证明通过网络翻译把两个独立 Lean 库接起来，弱可逆、化学计量子空间、向量场一致，crnt-lean 意义的复平衡推出 Shah–Guo 意义的复平衡（单向）。
6. 新意和校验：新的是接桥和 Lean 里的稳定性陈述，不是数学；主定理和稳定性推论从干净构建由 Lean 内核校验，只依赖三条标准公理。

`ARXIV.md` 的摘要同步改，用里面的命令核长度和 ASCII。

## 4. 新结构和篇幅（目标约 1 万词、20 页上下；数字是估计）

| 节 | 内容 | 词数 |
|---|---|---|
| 摘要、分类信息 | 上面 6 句；MSC、ACM、Keywords 不变 | 250 |
| 1 Introduction | 背景（反应网络、亏量零定理、全局吸引子猜想史）→ Theorem 1.1（陈述原样）→ Contributions 3 条（1 一条完整书面证明，按形式证明逐步写；2 接桥；3 Lean 形式化含稳定性）→ Relation to previous work（数学已知：OpenAI Remark 3.5、Feinberg 讲义 Cor 5.10、Craciun）→ Proof strategy and organization | 1200 |
| 2 Mass Action Systems, Deficiency and Complex Balance | 2.1 Networks（Def 2.1 原样）；2.2 Kinetics and complex balance（Def 2.2 原样）；2.3 Solutions（Def 2.3 原样，加平行反应 Remark）；2.4 Matrices and notation（复形矩阵 Y、关联矩阵、加权 Laplacian、单项式向量 Ψ、最大范数）；2.5 The main theorem（精确形式原样） | 1100 |
| 3 Proof of the Main Theorem | 开头一段四步路线加 Figure 1 | 5000 |
| 3.1 Step 1 | 亏量零给出复平衡态，完整证明，跟 crnt-lean `Existence.lean`、`PositiveKernel.lean` 走：复平衡等价于 Laplacian 核条件；弱可逆给正核向量；两个行空间的维数是 s 和 n − ℓ、前者含于后者；亏量零让二者相等；按反应两端相等的指数缩放保持在核里；拼出 c = exp(p) | 1400 |
| 3.2 Step 2 | 有界性、持久性和紧容器：复平衡推出弱可逆（完整证明）；OpenAI 定理陈述加一段思路（注明完整书面证明见 BM 第 3.1 节）；相容类不变；紧容器推论 | 800 |
| 3.3 Step 3 | 复平衡的 Horn–Jackson 论证，跟 Shah–Guo `ComplexBalanced/` 走：熵函数性质；复平衡下的耗散不等式；耗散为零等价于对数间隙全为零等价于平衡点，平衡点的指数参数化；类内唯一；下降论证（聚点）；复平衡全局吸引子定理的证明 | 1700 |
| 3.4 Step 4 | 接桥：翻译定义和 Bridge 引理（数学不动） | 600 |
| 3.5 | 主定理证明的组装 | 250 |
| 3.6 | 稳定性：Proposition（复平衡层面）和 Corollary（陈述原样） | 700 |
| 4 Lean Formalization | 4.1 Scope（自写 608 行，上游各多少行）；4.2 Formal statement（主定理原文和每个定义的读法）；4.3 Correspondence（Table 1 二十多行、与正文不同之处、未形式化）；4.4 Verification and reproducibility（Lean 4.34.1、Mathlib 和两个上游的完整哈希、复现命令、三条公理、扫 sorry/admit/axiom/unsafe/native_decide/implemented_by、CI run 链接、没跑 leanchecker、可信基、P. Huang 核了哪些） | 1500 |
| 5 Examples and Discussion | 5.1 例子（环、两个连接类、临界 siphon、假设缺一不可）；5.2 每个假设用在哪；5.3 先前的形式化和怎么搜的；5.4 局限 | 1400 |
| 结尾 | Code availability；AI 两句小字原样；参考文献（现有 25 篇，补 Angeli–De Leenheer–Sontag 等真用到的） | — |

## 5. 证明怎么讲（数学不编的边界）

- 每个编号的引理、命题、定理都要在 Table 1 里对到一条 Lean 声明（本仓库或上游），文件和行号在上游源码里核过；对不上的写进「未形式化」。
- 第 3.1、3.3 节是把上游 Lean 证明写成人读的数学证明，正文写明证明来自哪个库、哪位作者，不当成我们的数学。
- OpenAI 的 persistence 只陈述、只给思路，不写成我们证过；正文说明它的状态（机器校验、据我们所知未经同行评审）。
- 复平衡在两个库之间只证了 crnt-lean 到 Shah–Guo 一个方向（`lean/DZGAC/Bridge.lean:133`），摘要、引言、正文、表格都写单向。
- 「与正文不同之处」照 BM 列：比如 Lean 的 Def 2.3 是双侧导数、亏量在 ℤ 里算、`(toCRNT N).DeficiencyZero` 的读法、Lemma 3.x(b) 的连接类部分没在 Lean 里单独证、Mathlib 的 log 0 = 0 约定等。
- 「未形式化」照 BM 列：平行反应约化 Remark、例子 5.2–5.4 和环的显式平衡点公式、第 5 节的讨论、persistence 以外的经典文献结论等。

## 6. 不动的地方（澎涛核过的）

- Definitions 2.1–2.3、主定理（Theorem 1.1 和精确形式）、稳定性推论（现 Corollary 3.7）的数学内容一字不改，只可能换编号。
- 作者、单位、共同一作脚注不变；没有致谢；AI 两句小字原样。
- Lean 代码不动，CI 和 `lean/Audit.lean` 照旧。
- 新写的部分（第 2.4 节记号、第 3.1–3.3 节的完整证明、Table 1 新加的上游行、第 4.3 节两个列表）澎涛没看过，PR 描述和汇报里单列，请他再看一眼。第 4.4 节「P. Huang 核对了定义」只写他核过的那几处。

## 7. 分工

| 谁 | 做什么 |
|---|---|
| agent W1 | 第 3.1 节：读 crnt-lean `7386777` 的 Existence、PositiveKernel、Deficiency 相关文件，写完整证明的 LaTeX 片段，附每个引理对应的 Lean 声明（文件:行号） |
| agent W2 | 第 3.2–3.3 节：读 Shah–Guo `b86bb99` 的 `ComplexBalanced/`、`DetailedBalance.lean`、`CompactClass.lean`、persistence 主定理，写完整证明的 LaTeX 片段，附 Lean 声明和「与正文不同之处」 |
| 主会话 | 第 1、2、3.4–3.6、4、5 节，Figure 1，统稿和全篇口径统一；改 `ARXIV.md`、`README.md` |
| codex（gpt-6.2-astra high） | 审稿人视角通读：夸大、和 Lean 对不上、单向写成双向、没核过的事实 |
| CI | `paper.yml` 编 PDF 和源码包，`build.yml` 照常；本机不编译 |

## 8. 做完的标准

PR 合并、build 和 pdf 两个 CI 绿；新 PDF 发给用户，本机副本和源码包换掉；PR 描述列清改了什么、哪些要澎涛复核；记忆和 wiki 笔记更新；worktree 删掉。背书人、Shah–Guo 的 arXiv 号、tag v1.0 照旧没做。
