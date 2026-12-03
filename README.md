# Lean Verification Lab
## 研究別形式証明進捗台帳 / Research formalization tracker

Research author: Ryutaro Yonezu  
Evidence snapshot / 証拠確認日: 2026-12-03 (JST)

This repository is a separate experimental workspace for formalizing published research. The original publications remain unchanged. A passing CI run proves only the Lean declarations actually checked, not the full paper, novelty, or human peer review.

本リポジトリは公開済み研究を形式化するための独立した試験環境です。原論文を変更しません。CI成功は実際に検証したLean命題に限られ、論文全体の正しさ、新規性、人間査読を意味しません。

## 1. Current progress / 現在の進捗

| Metric / 指標 | Count / 件数 |
|---|---:|
| Research records with verified partial formalization / 部分形式化済み研究 | 2 |
| Research lemmas passing Lean and axiom audit / 検証済み研究補題 | 20 |
| Of these, also checked by leanchecker and nanoda / うち追加の二検証器で型検証済み | 4 |
| Fully formalized papers / 完全形式化済み論文 | 0 |

The 4 independently type-checked lemmas are included in the total of 20; they are not additional lemmas. Infrastructure smoke-test declarations and auxiliary declarations in compiler/audit logs are excluded. Counts are not percentages of theorem coverage.

独立型検証済み4補題は20補題の内数。環境試験や自動生成された補助宣言は研究補題数に含めません。補題数は論文の完成率ではありません。

## 2. Research index / 研究番号別一覧

| Research / 研究 | Stage / 段階 | Lean | Axiom audit / 公理監査 | leanchecker + nanoda | Evidence / 証拠 |
|---|---|---:|---|---|---|
| No.01–91 | Not registered / 台帳未登録 | — | — | — | See individual slots below |
| No.92 | PARTIAL / 部分形式化 | 8 | PASS | 4/8 type-check PASS; display issue noted | [CI](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/46988071011) · [Code](https://github.com/yonezaemon1-hub/lean-verification-lab/blob/fbca0443139d57ddbec584ca70dd9b321235a6a7/LeanLab.lean) · [Scope](https://github.com/yonezaemon1-hub/lean-verification-lab/blob/fbca0443139d57ddbec584ca70dd9b321235a6a7/NO92_PILOT.md) |
| No.93 | PARTIAL / 部分形式化 | 12 | PASS | Not run / 未実施 | [CI](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/47001756209) · [Code](https://github.com/yonezaemon1-hub/lean-verification-lab/blob/0becbde26a4999ff26352a17275b96de0019b328/LeanLab.lean) · [Scope](https://github.com/yonezaemon1-hub/lean-verification-lab/blob/0becbde26a4999ff26352a17275b96de0019b328/NO93_PILOT.md) |

No.01–91: no research-specific formalization evidence registered in this lab at the snapshot; this does not assert publication status, correctness, or absence of work elsewhere. The index is not a publication census. Additional research numbers can be added after evidence is available.

<details>
<summary>個別管理枠 No.01–91 / Individual tracking slots (expand)</summary>

| Research | Lean progress | Evidence |
|---|---|---|
| No.01 | 台帳未登録 / Not registered | — |
| No.02 | 台帳未登録 / Not registered | — |
| No.03 | 台帳未登録 / Not registered | — |
| No.04 | 台帳未登録 / Not registered | — |
| No.05 | 台帳未登録 / Not registered | — |
| No.06 | 台帳未登録 / Not registered | — |
| No.07 | 台帳未登録 / Not registered | — |
| No.08 | 台帳未登録 / Not registered | — |
| No.09 | 台帳未登録 / Not registered | — |
| No.10 | 台帳未登録 / Not registered | — |
| No.11 | 台帳未登録 / Not registered | — |
| No.12 | 台帳未登録 / Not registered | — |
| No.13 | 台帳未登録 / Not registered | — |
| No.14 | 台帳未登録 / Not registered | — |
| No.15 | 台帳未登録 / Not registered | — |
| No.16 | 台帳未登録 / Not registered | — |
| No.17 | 台帳未登録 / Not registered | — |
| No.18 | 台帳未登録 / Not registered | — |
| No.19 | 台帳未登録 / Not registered | — |
| No.20 | 台帳未登録 / Not registered | — |
| No.21 | 台帳未登録 / Not registered | — |
| No.22 | 台帳未登録 / Not registered | — |
| No.23 | 台帳未登録 / Not registered | — |
| No.24 | 台帳未登録 / Not registered | — |
| No.25 | 台帳未登録 / Not registered | — |
| No.26 | 台帳未登録 / Not registered | — |
| No.27 | 台帳未登録 / Not registered | — |
| No.28 | 台帳未登録 / Not registered | — |
| No.29 | 台帳未登録 / Not registered | — |
| No.30 | 台帳未登録 / Not registered | — |
| No.31 | 台帳未登録 / Not registered | — |
| No.32 | 台帳未登録 / Not registered | — |
| No.33 | 台帳未登録 / Not registered | — |
| No.34 | 台帳未登録 / Not registered | — |
| No.35 | 台帳未登録 / Not registered | — |
| No.36 | 台帳未登録 / Not registered | — |
| No.37 | 台帳未登録 / Not registered | — |
| No.38 | 台帳未登録 / Not registered | — |
| No.39 | 台帳未登録 / Not registered | — |
| No.40 | 台帳未登録 / Not registered | — |
| No.41 | 台帳未登録 / Not registered | — |
| No.42 | 台帳未登録 / Not registered | — |
| No.43 | 台帳未登録 / Not registered | — |
| No.44 | 台帳未登録 / Not registered | — |
| No.45 | 台帳未登録 / Not registered | — |
| No.46 | 台帳未登録 / Not registered | — |
| No.47 | 台帳未登録 / Not registered | — |
| No.48 | 台帳未登録 / Not registered | — |
| No.49 | 台帳未登録 / Not registered | — |
| No.50 | 台帳未登録 / Not registered | — |
| No.51 | 台帳未登録 / Not registered | — |
| No.52 | 台帳未登録 / Not registered | — |
| No.53 | 台帳未登録 / Not registered | — |
| No.54 | 台帳未登録 / Not registered | — |
| No.55 | 台帳未登録 / Not registered | — |
| No.56 | 台帳未登録 / Not registered | — |
| No.57 | 台帳未登録 / Not registered | — |
| No.58 | 台帳未登録 / Not registered | — |
| No.59 | 台帳未登録 / Not registered | — |
| No.60 | 台帳未登録 / Not registered | — |
| No.61 | 台帳未登録 / Not registered | — |
| No.62 | 台帳未登録 / Not registered | — |
| No.63 | 台帳未登録 / Not registered | — |
| No.64 | 台帳未登録 / Not registered | — |
| No.65 | 台帳未登録 / Not registered | — |
| No.66 | 台帳未登録 / Not registered | — |
| No.67 | 台帳未登録 / Not registered | — |
| No.68 | 台帳未登録 / Not registered | — |
| No.69 | 台帳未登録 / Not registered | — |
| No.70 | 台帳未登録 / Not registered | — |
| No.71 | 台帳未登録 / Not registered | — |
| No.72 | 台帳未登録 / Not registered | — |
| No.73 | 台帳未登録 / Not registered | — |
| No.74 | 台帳未登録 / Not registered | — |
| No.75 | 台帳未登録 / Not registered | — |
| No.76 | 台帳未登録 / Not registered | — |
| No.77 | 台帳未登録 / Not registered | — |
| No.78 | 台帳未登録 / Not registered | — |
| No.79 | 台帳未登録 / Not registered | — |
| No.80 | 台帳未登録 / Not registered | — |
| No.81 | 台帳未登録 / Not registered | — |
| No.82 | 台帳未登録 / Not registered | — |
| No.83 | 台帳未登録 / Not registered | — |
| No.84 | 台帳未登録 / Not registered | — |
| No.85 | 台帳未登録 / Not registered | — |
| No.86 | 台帳未登録 / Not registered | — |
| No.87 | 台帳未登録 / Not registered | — |
| No.88 | 台帳未登録 / Not registered | — |
| No.89 | 台帳未登録 / Not registered | — |
| No.90 | 台帳未登録 / Not registered | — |
| No.91 | 台帳未登録 / Not registered | — |

</details>

## 3. Verified scope / 検証済み範囲

### No.92 — Exact Root-Toggling Independent Set Reconfiguration Distances on Block Graphs

[Original publication / 原論文](https://github.com/yonezaemon1-hub/no92-root-toggling-independent-set-reconfiguration/blob/main/No92.md) · source Git blob: `02fa6aa0dbb6083b5af0b08c73b797fbe8fbde9b`

| Declaration | Lean + axiom audit | leanchecker + nanoda |
|---|---|---|
| `no92_slot_bound_arithmetic` | PASS | Type-check PASS* |
| `no92_child_slot_bound` | PASS | Type-check PASS* |
| `no92_group_sum_identity` | PASS | Type-check PASS* |
| `no92_group_size_bound` | PASS | Type-check PASS* |
| `no92_group_slot_sum` | PASS | Not run |
| `no92_group_slot_total_bound` | PASS | Not run |
| `no92_max_slot_bound` | PASS | Not run |
| `no92_recurrence_bound_from_groups` | PASS | Not run |

* [Independent run](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/46923427998) ([exact source](https://github.com/yonezaemon1-hub/lean-verification-lab/blob/93b096252ce52674e18985c39634afa591dad947/LeanLab.lean)): 1,595 declarations including dependencies; zero typechecker errors, one pretty-printer error ("Unable to print axioms"). The 4 research statements are checked in that earlier snapshot; the additional 4 are not independently rechecked yet. [Latest Lean run](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/46988071011): 18 audited declarations, including auxiliaries, not 18 research lemmas.

Scope: numeric arguments in Theorem 4. Graph-derived hypotheses, distance recurrence as a graph theorem, connectivity, sharpness and the other full theorems are not formalized. Independent semantic review remains pending.

### No.93 — Weighted Boundary Interfaces for Symmetric-Difference Independent Set Reconfiguration

[Original publication / 原論文](https://github.com/yonezaemon1-hub/no93-weighted-boundary-interfaces-symisr/blob/main/No93.md) · source Git blob: `c7f49dba0cb638b2d1d37b341354281a91130491`

| Declaration | Source scope | Lean + axiom audit |
|---|---|---|
| `no93_T5_sweep_bound` | T5 numeric sweep bound | PASS |
| `no93_T5_endpoint_bound` | T5 endpoint bound | PASS |
| `no93_T6_profile_bound` | T6 numeric profile bound | PASS |
| `no93_T7_padding` | T7 parity and padding | PASS |
| `no93_T8_normalization` | T8 finite-coordinate normalization | PASS |
| `no93_T8_profile_count` | T8 conditional count arithmetic | PASS |
| `no93_T10_test_count` | T10 conditional test count | PASS |
| `no93_cost_shift_injective` | T10 finite cost shift with infinity | PASS |
| `no93_T10_representative_length` | T10 representative length | PASS |
| `no93_T10_tail_equivalence` | T10 abstract equivalence assuming tail formulas | PASS |
| `no93_T11_sum_weight` | T11 sum of event weights | PASS |
| `no93_T11_sync_weight` | T11 synchronized weight lower bound | PASS |

[CI evidence](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/47001756209): 27 audited declarations including auxiliaries. Independent type checking not run. T1–T4, T9, full graph-level T5–T11 proofs, and independent semantic review remain pending. T11 product exactness and witness reconstruction are not established by these lemmas.

## 4. Infrastructure / 検証基盤

| Check | Result | Evidence |
|---|---|---|
| Lean 4.36.0 + Lake + automatic CI | PASS | [Baseline](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/46921291144) |
| Incorrect proof rejection | Expected failure / PASS | [Negative control](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/46921780928) |
| `sorry` rejection | Expected failure / PASS | [Negative control](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/46921785941) |
| Custom axiom rejection | Expected failure / PASS | [Negative control](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/46921790795) |
| Mathlib 4.36.0 graph-library smoke test | PASS | [CI](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/46922452908) |
| Bundled leanchecker + nanoda | Conditional PASS: display error remains | [CI](https://github.com/yonezaemon1-hub/lean-verification-lab/actions/runs/46923056625) |

Negative-control branches intentionally contain invalid proofs. Their red CI status is expected, not a failure of the baseline or a published research result. Never merge those branches into main.

## 5. Status definitions / 判定ルール

- **Not registered / 台帳未登録:** no verified research-specific entry in this repository.
- **In progress / 実行中:** candidate source submitted; successful evidence not yet confirmed.
- **PARTIAL / 部分形式化:** at least one named research lemma has successful Lean build and allowed-axiom audit; remaining paper coverage is explicit.
- **FULL / 完全形式化:** all claimed theorem statements and necessary proof obligations in a defined scope are mechanically proved, mapped to the source and independently reviewed for semantic correspondence. No research currently meets this status.
- **HOLD:** unresolved error, missing evidence or semantic mismatch. Do not count unverified declarations.

Approved axiom allowlist: `propext`, `Classical.choice`, `Quot.sound`. Warnings are treated as failures for the current build workflow. Changes must preserve statement scope, and failing proof attempts must not be turned into success by weakening a claim or introducing unapproved axioms.

## 6. How to check / 確認方法

- [All Actions runs / 全実行履歴](https://github.com/yonezaemon1-hub/lean-verification-lab/actions)
- Green check: configured checks passed; yellow: running/queued; red: failure (including intentional negative controls).
- For a research entry, open its evidence and exact commit links above. Read scope before interpreting a PASS.
- This README is a manually maintained evidence snapshot, not a live auto-updating dashboard. Update only after inspecting the source and completed logs; do not infer full proof from a green mark.

No human peer review or novelty determination is claimed here. Formalization does not replace source-level mathematical review or author approval.
