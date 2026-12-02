# 前提清单与消除路线（Premises and elimination roadmap）

最后更新：2026-12-02。三条主定理都以显式前提 structure 为参数，**不使用 `axiom`**。
`lake env lean AxiomsCheck.lean` 应只显示 `propext, Classical.choice, Quot.sound`。

形式化模式（与 Our-Proof、k2 一致）：
* 外部文献结果、大规模计算 → 显式前提字段，逐条注明出处；
* 数值证书 → 导出为 Lean 数据，用 `decide +kernel` 在内核中检查（不用 `native_decide`）；
* 论文的零点定理 = Dirichlet GRH（Sutherland 核查的 lsernau/grh-lean），作为显式假设
  `DirichletLNonvanishingRightOfHalf`（`External/ZeroTheorem.lean`，谓词钉住 grh-lean 版本）。

## 一、已在 Lean 中完整证明

| 内容 | 文件 |
|---|---|
| 定义 `D_b, D_{1,2}, B_b, E_j, LiLiu, C_2, C_N, H_N` | `Core/` |
| 拆分恒等式 `D_b = D_{1,2} − B_b`（半素数唯一分解） | `Core/Split.lean` |
| `C_2 ≥ 1/2`、`C_2 > 0.65`、`C_N ≥ C_2`、`H_N > 0` | `Core/SingularSeries.lean`、`Analytic/AllEvenC2.lean` |
| 对数/指数界：`log(500000/349999)` 25 项级数、`log(25/18) < 0.335`、`e^{42.83} < 4·10¹⁸` | `Arithmetic/` |
| 1.70 最终比较（余量约 5·10⁻¹³）、误差预算 | `Arithmetic/Comparison170.lean`、`ErrorBudget.lean` |
| 符号权 `w ≤ 18`（25 频带、190 行、350 模式，内核检查） | `Certificates/SignedWeight/` |
| 190 行汇总 = R、表 1 八行、系数 6.633776680679 由整数收据重建 | `Certificates/Rows170.lean`、`Bad170.lean` |
| 角积分 `∫ du/(u(1−u)) = log(1/b)` | `Analytic/AngleIntegral.lean` |
| 全偶数 1,904 格逐格比较（16 块，`decide +kernel`）、覆盖 [42.83, 980]、bridge/半直线单调性 | `Certificates/AllEvenCells/`、`Main/AllEvenCells.lean` |
| §4 初等引理：奇调和和、`G_*(Q)` 闭式下界 (ae:den)、(ae:loss)、`V_N(z)/C_N` 换算 | `Analytic/AllEven*.lean` |
| 筛法库（从 k2 移植）：加法/乘法大筛、Selberg Λ²、Buchstab、exp 包络 | `Sieve/` |
| 算术大筛 `#S ≤ (H+1+Q²)/G(Q)`（含 Montgomery 引理） | `Sieve/LargeSieve/ArithmeticLargeSieve.lean` |
| §3.1–3.2 分布/transfer 的约 40 个归约与数值引理 | `Distribution/` |
| 由前提组装三条主定理 | `Main/` |

## 二、仍为前提的部分

### 1+1.699998 显式门槛（`Main/SignedThresholdFine.lean`）

| 字段 | 论文位置 | 性质 | 路线 |
|---|---|---|---|
| `Rows170Premises.rough_lower`, `row_lower`（190 行） | §2.6、§3.1–3.2 | 下界筛 + 分布估计 + 四重积分 | 分布层见下；最紧行为 [1]、[0]、[2] |
| `positive_upper` | §3.5 | 上界筛 + 32,044 角模式 | 进行中：逐模式前提 + Lean 汇总（`Certificates/Pos170/`） |
| `excluded_upper_angle` | §3.5 | Selberg 上界 + 角积分 | 角积分已证；剩 Selberg 点态上界 |
| 分布层：`BSLemma3Premise` | §3.1 | GRH 下的素数等差数列区间估计 | 进行中：移植 k2 显式公式 |
| 分布层：`RoughSWSmallModuliPremise` | §3.1 | GRH + Perron | 计划 WP-2 |
| 分布层：`DistLocalPremise`（Chan Prop 3.2 型） | §3.1 | **需谱理论**：Γ₀(q) 两尖点的 Kuznetsov、Kim–Sarnak 7/64、Weil/Deligne、谱大筛 | 超出 GRH；作为显式外部前提（`External/Spectral/`，进行中） |
| 分布层：`TransferPPDeepPremise`, `TransferEulerDeepPremise` | §3.2 | 线性筛叶子 + 组装 | 计划 WP-6、WP-9 |

### 全偶数 1.9996（`Main/AllEvenCells.lean`，`AllEvenCellPremises`）

| 字段 | 性质 | 路线 |
|---|---|---|
| `goldbach_verified` | Oliveira e Silva–Herzog–Pardi 2014 的 4·10¹⁸ 验证 | 🔒 永久外部 |
| `avail_first` | Li–Shen Prop 2.1 首格（m = .008） | 由 Our-Proof §2 Lean 结果接入（进行中） |
| `avail_lower`（其余格）、`bridge_lower` | Li–Shen 每格下界（另一篇论文 + 数值求解） | 🔒 暂作外部 |
| `halfline_lower` | Li–Shen Prop 3.1 | 改用 Our-Proof §3 Lean（重调常数到 0.0127，需 0.0123）（进行中） |
| `v_lower`、`den_table` | 有限计算（v(z) 乘积、16 个 `G_*(n)` 表值，n ≤ 1.5·10⁶） | 可在 Lean 中验证 |
| `exclusion`、`selberg_square`、两个尾部排除 | 大筛 + Lee–Nosal、Rosser–Schoenfeld | 算术大筛已证，剩超水平集积分与长度/余项估计 |

### 移位 2（`Main/ShiftTwo.lean`）

| 字段 | 来源 |
|---|---|
| `wu_lower` | J. Wu, Acta Arith. 114 (2004) Thm 4：π₁,₂(x) ≥ 1.104·Π(x)（已审稿）。不引入 Runbo Li 1.2759，指数放宽为 0.72 |
| `wei_upper` | Wei 3.27·log(1/b)（Zenodo 预印本） |

## 三、与 Our-Proof Lean 的关系

方案见 `notes/` 与共享盘 `ourproof-reuse-plan.md`：其 §2 首格直接对应我们的 `avail_first`；
其 §3 在 log N ≥ 4600 上重调 AP 误差常数链（κ 4.4 → 约 3.855）可得系数约 0.0127，满足半直线需要。
论文原值 0.0420627 依赖 Our-Proof 中未证明的 `UniformAP`，暂不采用。
