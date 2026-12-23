[English](README.md) | [简体中文](README_zh.md)

# navier-stokes-breakdown-lean4

ℝ³ 上带外力的不可压 Navier–Stokes 方程有限时间破裂（Clay 千禧年问题的选项 (C)）的 Lean 4 证明，陈述与 MathDB 第 [315852](https://mathdb.com/p/315852) 号问题的固定形式化陈述完全一致。分支 [`periodic`](../../tree/periodic) 证明选项 (D)，即环面 ℝ³/ℤ³ 上的同一结论。


**分支 `periodic`：** 本分支的 `Submission.lean` 证明选项 (D)，即 MathDB 模块 `FtpEvalBench.Sun_NavierStokes_navier_stokes_breakdown_periodic_proof`（`target_hash` 为 `539ada7d7b4cb22d`）：环面 ℝ³/ℤ³ 上的同一结论，初始数据与外力均为周期的，且不存在全局光滑的周期解。本 README 其余部分描述分支 `main`（选项 (C)），其他内容两个分支相同。

- **作者：** Yao Xu ([@cadamcat](https://github.com/cadamcat))；见[作者与署名说明](AUTHORS.md)。
- **数学结果与形式证明：** OpenAI，*Finite time blowup for Navier–Stokes*（2026），及其 Lean 形式化 [openai/NavierStokesAndEuler](https://github.com/openai/NavierStokesAndEuler)。本仓库把该证明迁移到 MathDB 检查提交所用的 Lean 4.33.1 与 Mathlib v4.33.1，并把它接到 MathDB 的陈述上。
- 本项目在 AI 协助下开发；所有证明均由 Lean 4 内核验证。

## 主要结果

`Submission.solution : Problem.Target`，位于 [Submission.lean](Submission.lean)。

`Problem.Target` 声明于 MathDB 的固定模块 `FtpEvalBench.Sun_NavierStokes_navier_stokes_breakdown_R3_proof`（[mathdb-lean/problems](https://github.com/mathdb-lean/problems)，提交 `a112aa3920fb2ca51721c59b0fb85732c340fe72`，`problems/315852`）。MathDB 检查提交时会提供该模块，本仓库不复制它，由 [scripts/verify.sh](scripts/verify.sh) 下载。其中的定义是 formal-conjectures 对 Fefferman 官方问题描述的转写。`Target` 断言：对每个黏性系数 ν > 0，存在 ℝ³ 上光滑、无散度、连同各阶导数比 1 + |x| 的任意次幂衰减得更快的初速度 u₀，以及 ℝ³ × [0, ∞) 上光滑、按 1 + |x| + t 同样衰减的外力 f，使得不存在 ℝ³ × [0, ∞) 上的光滑速度与压力 (u, p)，以这组数据解 Navier–Stokes 方程且能量有界。

最终定理只用到公理 `propext`、`Classical.choice` 和 `Quot.sound`。仓库中没有任何证明使用 `sorry` 或额外公理。

## 构建与验证

需要 Git、curl 和 [elan](https://github.com/leanprover/elan)，并把 `lake` 加入 `PATH`。在仓库根目录运行：

```sh
lake exe cache get
./scripts/verify.sh
```

第一条命令下载编译好的 Mathlib 缓存，用于单独构建证明（`lake build`）。脚本按固定提交下载 MathDB 的固定模块及其 `Challenge.lean`，用 MathDB 的 `target_hash` 核对哈希；然后在 `.verify/` 下的检查项目中（该项目另外依赖 formal-conjectures `e04cc601`，Mathlib 版本相同）对它们编译 `Submission.lean`，并打印 `Submission.solution` 的公理（[Verification/Axioms.lean](Verification/Axioms.lean)）。哈希不符、出现 `sorryAx` 或三条以外的公理，或者 MathDB 的 `Challenge.lean`（以 `sorry` 证明的陈述）没有显示 `sorryAx` 时，脚本都会失败。

v1.0.0 版本的检查记录见 [docs/verification.md](docs/verification.md)。

## 目录

| 路径 | 内容 |
| --- | --- |
| [Submission.lean](Submission.lean) | `Submission.solution : Problem.Target`：逐字段由 OpenAI 的结构重建 MathDB 的结构 |
| [NavierStokes/](NavierStokes) | OpenAI 对 `NavierStokes.Comparator.navier_stokes_breakdown_R3` 及 `…_periodic` 的证明所涉及的 608 个模块，其中 116 个有改动（见下文），主要为适配 Lean 4.33.1 作了修改 |
| [BACKPORT.patch](BACKPORT.patch) | 相对 OpenAI `f9e8bc5b` 源码的全部改动 |

MathDB 的陈述与 OpenAI 的陈述是同一份 formal-conjectures 定义的两份拷贝（28 个条款逐字相同）。Lean 把两份拷贝视为不同的常量，所以 `Submission.lean` 逐字段重建每个取值为 `Prop` 的结构，每个字段都是定义相等的。`BACKPORT.patch` 中几乎所有改动都是 Lean 4.34 改了名的核心引理；另有七处是旧版 Mathlib 的 `simp` 不再能自动证明的 `n ≤ ∞` 侧目标。此外，任何一行都不以单词 `constant` 开头，因为 MathDB 的源码扫描会把它当作 Lean 3 的 `constant` 声明：OpenAI 的函数 `GlobalSlowProfiles.constant`（常值剖面）改名为 `constProfile`，名为 `constant` 的结构字段在行首处写作 `«constant»`（同一个标识符），注释行重新换行。

各来源及其许可证见 [THIRD_PARTY.md](THIRD_PARTY.md)。
