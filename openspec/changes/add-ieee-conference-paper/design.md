# Design：從 DIC3 規格到 IEEE 會議論文

## Context

- 來源：DIC3 refactor repo（A–F、Intro、Related Work、5 個 capability spec）與組內 repo 的 `DESIGN.md`、`research/proposal_source.md`、`research/evaluation_protocol.md`。
- 目標：英文、IEEEtran conference 雙欄、約 6 頁的初稿，可在 Overleaf 免費版直接編譯。
- 限制：Proposal 階段，沒有實作、沒有實驗數據；Overleaf 免費版沒有 Git bridge。

## Goals / Non-Goals

**Goals**
- 一份能編譯、結構完整的會議論文初稿（Abstract → Conclusion → References）。
- 每個章節都能回溯到 DIC3 的某份文件或 spec。
- AI 助手可以透過 MCP 直接同步 Overleaf，或使用者用 zip 一鍵上傳。

**Non-Goals**
- 不產生任何實驗結果、不填 Table 的數值。
- 不實作 Energy Detective 程式（留給期末 `/opsx:apply`）。
- 不選定最終投稿會議；`\IEEEoverridecommandlockouts` 與作者欄位保留可改。

## Decisions

### D1 論文語言與模板

用英文＋官方 `IEEEtran.cls`（`conference` 選項）。Overleaf 內建 IEEEtran，本機以 TinyTeX 安裝同一 class，避免兩邊版面不同。中文原文保留在 DIC3，不放進論文。

### D2 章節與來源對應

| 論文章節 | 主要內容 | 來源 |
|---|---|---|
| Abstract／Index Terms | A–F 濃縮為 ~200 字 | DIC3 `01-AtoF…md` A–F |
| I. Introduction | 動機、研究問題、限制、三項貢獻 | DIC3 `02-introduction.md`（G–L） |
| II. Related Work | 工具型 LLM Agent、LLM 異常偵測、建築資料 Agent、領域實務；比較表 | DIC3 `03-related-work.md`（M–O） |
| III. Design Principles | 5 cores＋3 trade-offs 轉為設計原則 | DIC3 `01-AtoF…md` |
| IV. Proposed System | 八模組架構圖、六個白名單工具、B0/B1、門檻、事件合併、Algorithm 1 | DIC3 spec 五個 capability、`proposal_source.md` §5 |
| V. Evaluation Design | RQ1–RQ3、資料選樣、合成注入、10 案例×3 次、三組對照、指標表 | `evaluation_protocol.md` |
| VI. Discussion & Limitations | 10 details 中的關鍵問題、外部效度 | DIC3 `01-AtoF…md` 10 details、protocol 限制 |
| VII. Conclusion | 預期貢獻與後續工作 | DIC3 Intro 1.5 |

### D3 圖表做法

DIC3 的 PNG 圖是中文，不適合英文論文。架構圖以 TikZ 重畫（向量、Overleaf 可直接編譯、文字可修改）。演算法用 `algorithm`＋`algorithmic`，比較表與評估指標用 `booktabs`。

### D4 Proposal 階段的寫法

所有效益寫成 "is designed to"、"we hypothesize"；結果表只放欄位與 "TBM"（to be measured）。說明用合成案例必須標明 illustrative。這是 `paper-content-integrity` spec 的核心。

### D5 MCP 與 Overleaf 同步

| 方案 | 需求 | 採用 |
|---|---|---|
| Overleaf Git bridge／GitHub sync | Premium | 不可用 |
| `overleaf-mcp`（npm，Playwright 瀏覽器自動化） | 免費帳號、Node 20+、Chromium、可開視窗登入 | 主要方案，`.mcp.json` 專案層級註冊 |
| `scripts/build.sh` 產生 zip → Overleaf「New Project → Upload Project」 | 無 | 備援、首次建立專案 |

帳密以 `${OVERLEAF_EMAIL}`／`${OVERLEAF_PASSWORD}` 從環境變數展開，`.env` 加入 `.gitignore`。`overleaf-mcp` 是第三方套件，README 需提醒風險（帳密交給本機程式）。

### D6 Spec-driven 流程

`/opsx:propose`（本 change）→ 依 tasks 寫 LaTeX＝`/opsx:apply` → 編譯與 `openspec validate --strict` 驗收 → `openspec archive` 併入 `openspec/specs/`。

## Risks / Trade-offs

- **英文改寫可能偏離原意** → 每節保留來源對應（D2），組員在 Overleaf 審閱。
- **overleaf-mcp 依賴網頁結構，Overleaf 改版可能失效** → 保留 zip 上傳備援。
- **頁數超過會議限制** → 初稿先求完整，投稿前再依會議 CFP 刪減 Related Work 表與 Discussion。
- **參考文獻多為 arXiv preprint** → bib 中標 arXiv 編號，不宣稱正式出版狀態。
