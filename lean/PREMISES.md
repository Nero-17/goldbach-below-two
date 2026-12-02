# 前提清单与消除路线（Premises and elimination roadmap）

三条主定理都以显式前提 structure 为参数（`External/Premises.lean`），不使用 `axiom`。
`lake env lean AxiomsCheck.lean` 应只显示 `propext, Classical.choice, Quot.sound`。

## 已在 Lean 中完整证明（无前提）

| 内容 | 文件 |
|---|---|
| `D_b, D_{1,2}, B_b, E_j, LiLiu` 的定义 | `Core/Defs.lean` |
| (1.1) `D_b(N) = D_{1,2}(N) − B_b(N)`（半素数唯一分解） | `Core/Split.lean` |
| `C_2 ≥ 1/2`、`C_N ≥ C_2`、`H_N > 0` | `Core/SingularSeries.lean` |
| `log(500000/349999)` 的 25 项级数上界；`log(25/18) < 0.335` | `Arithmetic/LogBounds.lean` |
| `e^{42.83} < 4·10^18` | `Arithmetic/ExpBounds.lean` |
| 误差预算 `2e-5 + 1e-6 + 3e-7·739.3281823/18 < 1/25000` | `Arithmetic/ErrorBudget.lean` |
| 最终比较 `prelog − 6.633776680679·log(500000/349999) > 3439258/10^12`（余量约 5·10⁻¹³） | `Arithmetic/Comparison170.lean` |
| 由前提组装三条主定理（点态计数 `18 D_{1,2} ≥ Σw − Σ_{≥3}w⁺`、区间分段、无穷性论证） | `Main/*.lean` |

## 前提（尚未形式化）

| 前提字段 | 论文位置 | 性质 | 消除难度 / 路线 |
|---|---|---|---|
| `SignedSievePremises.w_le_18` | §2.6 | 有限组合检查（190 系数 × 350 标签模式） | **低**：把 `advance-actual-seed.json` 导出为 Lean 数据，具体化 `w`，用 `decide` 检查。第二阶段首选 |
| `SignedSievePremises.rows_lower` | §2.6 表 1；§3.1 分布估计；§3.2 transfer | 解析（显式 BV 型分布 + 下界筛 + 四重积分数值） | **很高**：需显式 Dirichlet 零点定理（`zero` 文献，已有 Lean 内核检查）、Buchstab 恒等式、下界筛函数、37,884 个盒子的有向积分 |
| `SignedSievePremises.positive_upper` | §3.5 | 解析 + 32,044 个角模式数值 | 很高：上界筛 + 角积分数值证书 |
| `SignedSievePremises.excluded_upper` | §3.5 | 解析 + 有序胞腔整数合计 | 很高：上界筛（Selberg）+ 角积分 |
| `AllEvenPremises.goldbach_verified` | §4 | 外部计算（Oliveira e Silva–Herzog–Pardi 2014） | 不可行（4·10^18 规模计算），保留为外部前提 |
| `AllEvenPremises.cells` | §4.1（1,904 格） | 依赖 Li–Shen 下界 + 大筛 + 有限比较 | 中高：比较不等式 (ae:comparison) 是有限的初等数值，可先把 Li–Shen 的 `m, log z` 作为更细的前提、把 1,904 格比较搬进 Lean |
| `AllEvenPremises.bridge`, `half_line` | §4.2 | Li–Shen Prop. 3.1 + 大筛（Montgomery–Vaughan） | 中高：大筛在 Mathlib 中尚无，需新写 |
| `ShiftTwoPremises.wu_lower` | §5（替代 Runbo Li Thm 1.3） | J. Wu, Acta Arith. 114 (2004) Thm 4：π₁,₂(x) ≥ 1.104·Π(x) | 外部文献结果（已审稿）。Runbo Li 的 1.2759 按用户决定不引入，因此指数从 0.699998 放宽到 0.72 |
| `ShiftTwoPremises.wei_upper` | §5 | Wei §6、表 1 | 外部文献结果 |

## 建议的下一步（第二、三阶段）

1. `Certificates/SignedWeight.lean`：具体化符号权，证 `w_le_18`（纯有限检查）。
2. 把 `cells` 拆成「Li–Shen 每格 `(m, log z)` 下界」+「比较不等式 (ae:comparison)」两层，后者在 Lean 中逐格证明。
3. `Sieve/` 通用层：Buchstab 恒等式、Selberg 上界筛、大筛不等式；与共享盘 `sieve-formalization` 课题清单共用。
