# 前提清单（v3，2026-12-02）

三条主定理都以显式前提 structure 为参数，**不使用 `axiom`**；
`lake env lean AxiomsCheck.lean` 对全部 56 条检查定理只显示 `propext, Classical.choice, Quot.sound`。
形式化模式与 Our-Proof、k2 一致：外部文献结果写成显式前提并注明出处；重数值在 Lean 内核中验证（`decide +kernel`，绝不使用 `native_decide`），其余作为可复现的数值证书。详细交接与缺口清单见 [`HANDOFF.md`](HANDOFF.md)。

剩余前提分三类：
* **A 类：文献外部**。已发表文献结果及其最小颗粒度显式前提结构。
* **B 类：数值证书**。都是有限计算，脚本可以逐字节复现；按 k2 模式，核心部分进了内核。
* **C 类：待形式化的解析步骤**。仅剩最后两处顶层拼装与接线。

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
| `BSLemma3Premise` | Bordignon–Starichkova (arXiv 2211.08844v1) Lemma 3 / Schoenfeld 1976 | transfer-pp 逐点 $\sqrt{x}\log x$ 界 |
| `WeilKloostermanBound`、`SpectralData`（Kuznetsov、Kim–Sarnak 7/64、Deligne、谱大筛） | Drappeau (2015) 引理 4.3–4.5 等（`Kloosterman.lean`/`Kuznetsov.lean` 三处语句问题已修复） | 1+1.70 `distLocal_of_lit` |
| `DeshouillersIwaniecBesselPlusPremise` | Deshouillers–Iwaniec (1982) §2 / Pascadi (3.25)–(3.27)（显式常数见论文补充材料） | R1b 剩余 2 条 `plusTransform` Bessel 界（`holo` 与 `minus` 界已在 Lean 证出），闭合 `SpectralToKernelPremise` |
| `DispersionKernelReductionPremise` | Fouvry–Iwaniec / BFI / Drappeau (2015) / Chan Appendix A（显式常数见论文补充材料） | R2 剩余第 4 项 `KernelReductionPremise`（`SmoothingMain`/`CrossMain`/`VarianceMain` 已在 Lean 证出），闭合 `DispersionMajorantPremise` 与 `DistLocalPremise` |
| `goldbach_verified` | Oliveira e Silva–Herzog–Pardi 2014，4·10¹⁸ | 全偶数 |
| `wu_lower`、`wei_upper` | Wu, Acta Arith. 114 (2004) Thm 4 的 1.104；Wei 的 3.27 | 移位 2 |
| `DusartBounds`、`DusartMertensPremise`、`DusartThetaPremise` 等 | Dusart 2018 | 角计数、v(z)、截断（**常数凭记忆转写，需对照原文核对**） |
| Li–Shen 每格下界 `avail_lower`、`bridge_lower` | Li–Shen 论文 | 全偶数 |
| `OurProofPremises.section_two` | Our-Proof Lean 4.35 `section_two_under_grh` | 全偶数首格：Lean 已证，但在 4.35 上游工程中 |
| `OurProofPremises.section_three_sharp` | 我们的上游补丁 `upstream/ourproof-sharp`（4.35，已构建，axioms 干净） | 全偶数半直线（系数 0.0127） |

## B 类：数值证书

| 前提 | 内核中已验证的部分 | 只由脚本检查的部分 |
|---|---|---|
| 1+1.70 正部 | 15,629 个正模式 cost 汇总 = positiveCost；20 个子区间 = microCharge；**全部 32,044 个角模式完备性及 `rest_upper`（`RestUpperKernel` + `RestUpper`）已无前提完整证出** | 无（`rest_upper` 已彻底闭合） |
| 1+1.70 行积分 `encRow`、`encRough` | 190 行汇总 = R | 每行多重积分的包络 |
| 全偶数 `v_band` | 其余 1,686 格的 v(z) 下界 | 218 个格，log z ∈ [12.875, 18] |
| 全偶数 `den_table` | (ae:den) 闭式下界 | 16 个 G_*(n) 表值，n ≤ 1.5·10⁶ |
| 正部每模式数据（K、d、local） | 通用定理 `main_of_uniform` | 15,629 组 (Kc, mass) 数据 |

## C 类：解析步骤进度

| 前提 | 状态 |
|---|---|
| 小模 RoughSW：`RoughSWLemma` | **已完整证出**（`Distribution/RoughSWProof/Perron/`） |
| dist-local：`SpectralToKernelPremise`、`DispersionMajorantPremise`、`DistLocalPremise` | **已完整闭合**（`External/Spectral/R1b/Complete.lean`、`Distribution/R2/Complete.lean` `distLocal_of_lit`，仅依赖 A 类最小文献前提结构） |
| transfer-euler：`TransferEulerDeepPremise` / `ScalarSlackPremise` | **已完整证出**（`Distribution/TransferEuler/Close/DeepTower.lean`） |
| 截断：T5、T6、T10 | **已完整证出**（`Distribution/WP57/{T10,T56}.lean`） |
| 角计数 `angle_field_170`（含 `hL`） | **已完整证出**（`Upper170/AngleSum/Final.lean`，仅用 `DusartBounds`） |
| 正部非正模式 `Pos170Premises.rest_upper` | **已无外部前提完整证出**（`Upper170/RestUpperKernel` + `Upper170/RestUpper.lean`） |
| 全偶数排除项：`exclusion`、`selberg_square`、`bridge_exclusion`、`halfline_exclusion` | **已完整证出**（`AllEvenExcl/{LengthSums,Bridge,HalfLine,FiniteCells,SpecialCells}.lean`） |
| `TransferPPDeepPremise` | `AtomBounds`、`BilinearLS`、`BrunRough`、`CaseOneBox` 已证；剩余最终拼装 `TransferPP/Complete` |
| 190 行与正部/排除项顶层接线（`Rows170Premises`、`pattern_upper`、`micro_upper`、`excluded_upper_angle`） | 全部 190 行结构约化（`AllRows.lean`）、`MicroUpper.lean`、`ExcludedSieve.lean`（Chan 8 层有序筛框架）已证；剩余对接 `TransferPPStatement`/`TransferEulerStatement` 与具体数值表实例化 |

## 已在 Lean 中完整证明（摘要）

* **核心与组装**：定义、拆分恒等式、C₂ > 0.65、三条主定理的组装，以及 1+1.70 最终比较（余量约 5·10⁻¹³）。
* **证书**：符号权 ≤ 18；190 行汇总与全量分类；正部汇总与 32,044 角模式完备性（`RestUpperKernel` + `RestUpper`）；全偶数 1,904 格比较与 1,686 格 `v(z)`。
* **筛法库**：加法、乘法与算术大筛；Selberg Λ² 及对角化；Rosser–Iwaniec/BJS 线性筛（含级数恒等式）；Buchstab 函数；Chan 8 层有序上筛组合框架。
* **分布层**：k2 平滑显式公式；§3.1 `RoughSWLemma`（仅用 GRH）；§3.1 `DistLocalPremise`（`R1b/Complete` + `R2/Complete`，含全部已证 R1b/R2 主项、谱大筛与 Bessel 界）；§3.2 `TransferEulerDeepPremise`；WP-7 T5/T6/T10；Heath–Brown 恒等式；TransferPP `AtomBounds`/`BilinearLS`/`BrunRough`/`CaseOneBox`。
* **全偶数排除项**：1,902 常规格、2 特殊格、桥接区间与半直线的全部排除项上界。
* **与 Our-Proof 的衔接**：GRH 桥；6 个对象桥；e^γ 界。
