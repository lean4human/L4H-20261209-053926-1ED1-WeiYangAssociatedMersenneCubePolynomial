# Cube polynomials of associated Mersenne graphs

## Original statement

For a positive integer $n$, the associated Mersenne graph $\mathcal{M}_n$ has as vertices the binary words of length $n$ in which every circular run of ones is immediately followed by a strictly longer run of zeros. Two vertices are adjacent when their Hamming distance is one.

Let $c_{n,k}$ count the vertex subsets of $\mathcal{M}_n$ whose induced subgraph is isomorphic to the Boolean hypercube $Q_k$. Its cube polynomial is $C_n(x)=\sum_{k=0}^n c_{n,k}x^k$. Determine $C_n(x)$ for every $n\ge 1$ by proving that $S(z)=\sum_{n\ge 1}C_n(x)z^n$ satisfies
$$
S(z)(1-z^2)D=N(1-z^2)-2z^2D,\qquad
D=1-z-z^2-xz^3-x(1+x)z^5,\qquad
N=z+2z^2+3xz^3+5x(1+x)z^5.
$$

## Source or original work

Jianxin Wei and Yujun Yang, Associated Mersenne graphs, arXiv:2407.08237v1, §6, Question 6.3. Theorems 3.1 and 3.8 give the vertex count and an edge count formula, respectively. The generating series formula is due to the TrureTuring project.

## Definitions and assumptions

The coordinates are labelled, so rotating a word can give a different vertex. The all-ones word is excluded and the all-zero word is admitted. Each inducing vertex subset is counted once. Since $Q_0$ has one vertex, $c_{n,0}$ is the vertex count, and $c_{n,1}$ is the edge count. The identity is in $\mathbb{Z}[x][[z]]$. The multiplier $(1-z^2)D$ has constant coefficient $1$ in $z$, so the identity uniquely determines every $C_n(x)$. The series starts at $n=1$. Under the empty-word convention in §1, $\mathcal{M}_0$ has one vertex and $C_0(x)=1$.

## Source attribution

Authors: Jianxin Wei, Yujun Yang

Location: §6, p. 18, Question 6.3 and the definition of the cube polynomial immediately preceding it.

Jianxin Wei and Yujun Yang asked for the cube polynomial in Question 6.3 of the 2024 preprint. Their Theorems 3.1 and 3.8 concern the vertex and edge counts. The TrureTuring project proves the full generating series identity in D5.S3.Combinatorics.Hamming.AssociatedMersenneCubePolynomial.result at commit 837f9c718ae0607cf45876459311ba4677717d22.

Previous manuscript commit: `dc4041fd43ef25c4d2054a055705b8db99daa317`

## 中文题面

对正整数 $n$，关联梅森图 $\mathcal{M}_n$ 的顶点是长度为 $n$ 的二进制串。在循环排列中，每段连续的 $1$ 紧接着一段严格更长的连续 $0$，这里的每一段都是极大的。两个顶点的汉明距离为 $1$ 时相邻。

令 $c_{n,k}$ 为 $\mathcal{M}_n$ 中诱导子图同构于布尔超立方体 $Q_k$ 的顶点子集数。其立方体多项式为 $C_n(x)=\sum_{k=0}^n c_{n,k}x^k$。对每个 $n\ge 1$ 求出 $C_n(x)$，具体地，证明 $S(z)=\sum_{n\ge 1}C_n(x)z^n$ 满足
$$
S(z)(1-z^2)D=N(1-z^2)-2z^2D,\qquad
D=1-z-z^2-xz^3-x(1+x)z^5,\qquad
N=z+2z^2+3xz^3+5x(1+x)z^5.
$$

## 中文假设

坐标有标号，循环移位可以得到不同的顶点。全 $1$ 串不在顶点集中，全 $0$ 串在顶点集中。每个诱导出超立方体的顶点子集只计一次。$Q_0$ 只有一个顶点，因此 $c_{n,0}$ 是顶点数，$c_{n,1}$ 是边数。等式在 $\mathbb{Z}[x][[z]]$ 中成立。乘子 $(1-z^2)D$ 关于 $z$ 的常数项为 $1$，因此等式唯一确定所有 $C_n(x)$。 级数从 $n=1$ 开始。按第 1 节的空串约定，$\mathcal{M}_0$ 有一个顶点，且 $C_0(x)=1$。

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human-lean4human.apps.nyxid.ai/en/problems) · [简体中文题库](https://lean4human-lean4human.apps.nyxid.ai/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human-lean4human.apps.nyxid.ai/zh/problems) · [English catalog](https://lean4human-lean4human.apps.nyxid.ai/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
