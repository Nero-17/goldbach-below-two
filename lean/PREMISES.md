# 前提清单（v1，2026-12-02）

三条主定理都以显式前提 structure 为参数，**不使用 `axiom`**；
`lake env lean AxiomsCheck.lean` 只显示 `propext, Classical.choice, Quot.sound`。
形式化模式与 Our-Proof、k2 一致：外部文献结果写成显式前提并注明出处；重数值只在 Lean 内核中验证最紧的一块，其余作为可复现的数值证书。

剩余前提分三类：
* **A 类：文献外部**。这些是不打算形式化的已发表结果。
* **B 类：数值证书**。都是有限计算，脚本可以逐字节复现；按 k2 模式，只有最紧的部分进了内核。
* **C 类：待形式化的解析步骤**。理论骨架已经在 Lean 中，这里只剩写明的这一步。

## 主定理入口

| 定理 | 文件 | 前提入口 |
|---|---|---|
| 1+1.70 显式门槛 `signed_pointwise_pos` | `Main/SignedThresholdPos.lean` | `Rows170Premises` + `Pos170Premises` + 排除项输入 |
| 全偶数 1.9996 `all_even_ourProof` | `External/OurProof/Bridges.lean` | GRH + `OurProofPremises` + `AllEvenCellPremises(Fine)` + 4·10¹⁸ 验证 |
| 移位 2 `shift_two` | `Main/ShiftTwo.lean` | `ShiftTwoPremises` |

## A 类：文献外部

| 前提 | 来源 | 用在 |
|---|---|---|
| `DirichletLNonvanishingRightOfHalf`（GRH） | lsernau/grh-lean，Sutherland 核查 | 分布层；Our-Proof 的 GRH 类已由它**证出**（`grh_of_nonvanishing`） |
| `goldbach_verified` | Oliveira e Silva–Herzog–Pardi 2014，4·10¹⁸ | 全偶数 |
| `wu_lower`、`wei_upper` | Wu, Acta Arith. 114 (2004) Thm 4 的 1.104；Wei 的 3.27 | 移位 2 |
| `WeilKloostermanBound`、`SpectralData`（Kuznetsov、Kim–Sarnak 7/64、Deligne、谱大筛） | Drappeau 引理 4.3–4.5 等 | 1+1.70 dist-local |
| `DusartBounds`、`DusartMertensPremise`、`DusartThetaPremise` 等 | Dusart 2018 | 角计数、v(z)、截断（**常数凭记忆转写，需对照原文核对**） |
| Li–Shen 每格下界 `avail_lower`、`bridge_lower` | Li–Shen 论文 | 全偶数 |
| `OurProofPremises.section_two` | Our-Proof Lean 4.35 `section_two_under_grh` | 全偶数首格：Lean 已证，但在 4.35 上游工程中 |
| `OurProofPremises.section_three_sharp` | 我们的上游补丁 `upstream/ourproof-sharp`（4.35，已构建，axioms 干净） | 全偶数半直线（系数 0.0127） |

## B 类：数值证书

| 前提 | 内核中已验证的部分 | 只由脚本检查的部分 |
|---|---|---|
| 1+1.70 正部 | 15,629 个正模式 cost 汇总 = positiveCost；20 个子区间 = microCharge | 16,415 个非正模式的权 ≤ 0（`rest_upper`） |
| 1+1.70 行积分 `encRow`、`encRough` | 190 行汇总 = R | 每行多重积分的包络；计划只在内核中做 [1]、[0]、[2] |
| 全偶数 `v_band` | 其余 1,686 格的 v(z) 下界 | 218 个格，log z ∈ [12.875, 18] |
| 全偶数 `den_table` | (ae:den) 闭式下界 | 16 个 G_*(n) 表值，n ≤ 1.5·10⁶ |
| 正部每模式数据（K、d、local） | 通用定理 `main_of_uniform` | 15,629 组 (Kc, mass) 数据 |

## C 类：待形式化的解析步骤

| 前提 | 状态 |
|---|---|
| 小模 RoughSW：`SmoothedRoughCharSumBound` | 正交性、去平滑、数值都已证；只剩围道积分（Perron + Borel–Carathéodory） |
| dist-local：`SpectralToKernelPremise`（R1）、`DispersionMajorantPremise`（R2） | 拆分已证；R1、R2 是 Chan 附录 A 的主体 |
| `BSLemma3Premise`（transfer-pp 中的逐点 √x·log x） | §3.1 已改由 GRH 证出；transfer-pp 还需要逐点版本 |
| transfer-euler：`ScalarSlackPremise` | 线性筛、F/f 主项、V(z) 与 C_BN 比较、F/f 连续性都已证；只剩 Rosser–Schoenfeld Mertens（A 类）加上塔高处的标量不等式 |
| 截断：T5、T6 | T10（两形式 Selberg ≤ 2001·C_N N/(D₁(αL)²)）已**完整证出**，只用 Dusart 上界；T5（ω 递推误差）、T6（∑1/(p−2) 部分求和）待做 |
| 190 行：每行的 `decomp`、`remainder`、`mainTerm` | 通用行定理、线性筛步、标记行的组合约化已证 |
| 排除项与逐模式：`upper`、`density`（Chan 有序筛系数）、`remainder` | 通用族筛定理已证 |
| 角计数 `hL`（r > R0 的部分求和） | 分纤维、π 差和 Dusart 代入已证 |
| 全偶数排除项：`exclusion`、`selberg_square`、两个尾部 | 算术大筛已证；半直线路线已在纸面推导 |

## 已在 Lean 中完整证明（摘要）

* **核心与组装**：定义、拆分恒等式、C₂ > 0.65、三条主定理的组装，以及 1+1.70 最终比较（余量约 5·10⁻¹³）。
* **证书**：符号权 ≤ 18；190 行汇总；正部汇总；全偶数 1,904 格比较；1,686 格的 v(z)。
* **筛法库**：加法、乘法与算术大筛；Selberg Λ² 及对角化；Rosser–Iwaniec/BJS 线性筛（含级数恒等式）；Buchstab 函数。
* **分布层**：k2 的平滑显式公式；§3.1 素数区间估计（仅用 GRH）；Heath–Brown 恒等式；除数界；约 40 个归约与数值引理。
* **与 Our-Proof 的衔接**：GRH 桥；6 个对象桥；e^γ 界。
