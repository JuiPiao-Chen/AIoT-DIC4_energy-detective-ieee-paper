# DIC4：Energy Detective IEEE 會議論文初稿（Overleaf × MCP × OpenSpec）

把 DIC3 用 OpenSpec 重構的期末專題提案 **Energy Detective：建築用電異常調查 AI Agent**（第25組），改寫成 **IEEE conference 格式的英文論文初稿**，放上 Overleaf，並透過 MCP 讓 Claude Code 直接讀寫 Overleaf 專案。論文本身也採 spec-driven 管理。

- 📄 論文 PDF：[`dist/paper.pdf`](dist/paper.pdf)
- ✏️ Overleaf 專案（唯讀）：<https://www.overleaf.com/project/6b0a61ffb93f3c6d7f611275/share#9234ba83a76e7422f4a963df613b7900ad4878bde243de15>
- 🧩 OpenSpec change：[`openspec/changes/add-ieee-conference-paper/`](openspec/changes/add-ieee-conference-paper/)
- 🔙 DIC3 來源：<https://github.com/JuiPiao-Chen/AIoT-DIC3_energy-detective-dic3-refactor>

> Proposal 階段：程式與實驗尚未實作，論文中沒有任何實測結果，結果表全部標示 *TBM*（to be measured）。

## 作業要求對應

| 作業要求 | 成果 |
|---|---|
| 1. Overleaf draft for IEEE conference | [`paper/main.tex`](paper/main.tex)（`IEEEtran` conference 雙欄、5 頁）＋[`paper/refs.bib`](paper/refs.bib)；上傳用 zip 由 `scripts/build.sh` 產生 |
| using MCP | [`.mcp.json`](.mcp.json) 註冊 [`overleaf-mcp`](https://www.npmjs.com/package/overleaf-mcp)，Overleaf 免費版就能用（以瀏覽器自動化同步，不需要 Git bridge） |
| 2. OpenSpec on GitHub | `openspec/`：change `add-ieee-conference-paper`（proposal → design → 4 個 capability specs → tasks），`openspec validate --strict` 通過 |

## 論文結構與 DIC3 來源

| 論文章節 | 來源（DIC3） |
|---|---|
| Abstract／Index Terms | A–F |
| I. Introduction | Introduction refactor（G–L）、三項預期貢獻 C1–C3 |
| II. Related Work＋Table I | Related Work refactor（M–O）、優缺點歸納表 |
| III. Design Principles | 5 Cores、3 Trade-offs |
| IV. Proposed System＋Fig. 1、Table II、Algorithm 1 | 五個 capability spec、DESIGN.md 八模組（Fig. 1 以 TikZ 重畫成英文版） |
| V. Evaluation Design＋Table III | evaluation_protocol.md（RQ1–RQ3、注入、10 案例×3、三組對照） |
| VI. Discussion & Limitations | 10 Details |
| VII. Conclusion | 預期貢獻與後續工作 |

## 目錄結構

```text
DIC-4/
├── paper/                 # Overleaf 專案內容
│   ├── main.tex           # IEEEtran conference
│   └── refs.bib           # [A1]–[A5]、[D1]–[D9]（同 DIC3 proposal_source.md §6）
├── scripts/build.sh       # latexmk → dist/paper.pdf；打包 dist/overleaf-upload.zip
├── dist/paper.pdf
├── openspec/
│   ├── config.yaml        # 專案限制（無實測結果、英文論文、Overleaf 免費版）
│   └── changes/add-ieee-conference-paper/
│       ├── proposal.md  design.md  tasks.md
│       └── specs/{paper-structure, paper-content-integrity, overleaf-mcp-sync, github-delivery}/spec.md
├── .mcp.json              # overleaf-mcp（帳密走環境變數）
├── .env.example
└── .claude/ .agents/      # openspec init 產生的 /opsx:* 指令（Claude Code、Antigravity）
```

## 上傳到 Overleaf（免費版）

**方法 A：zip 上傳（第一次建立專案時用）**

```bash
bash scripts/build.sh            # 產生 dist/paper.pdf 與 dist/overleaf-upload.zip
```

Overleaf → **New Project → Upload Project** → 選 `dist/overleaf-upload.zip` → 編譯器保持 pdfLaTeX → Recompile。

**方法 B：用 MCP 讓 Claude Code 直接同步**

1. 準備環境：Node.js 20+，以及 `npx playwright install chromium`。第一次登入會開啟 Chrome 視窗，所以要在有桌面的電腦上執行，遠端 headless 伺服器不行。
2. 設定帳密（不要 commit）：
   ```bash
   export OVERLEAF_EMAIL=you@example.com
   export OVERLEAF_PASSWORD='...'
   ```
3. 在 `DIC-4/` 啟動 `claude`，核准專案的 `.mcp.json`，用 `claude mcp list` 確認有 `overleaf-mcp`。
4. 在 Claude Code 裡依序說：
   ```text
   call the ping tool
   call overleaf_login
   call overleaf_list_projects            # 記下專案 id
   Push paper/main.tex to main.tex and paper/refs.bib to refs.bib in overleaf project <id>
   compile overleaf project <id> and download the PDF to dist/
   ```
5. 之後每次修改：本機改 `paper/main.tex` → 請 Claude 推送並在 Overleaf 編譯；組員在 Overleaf 改的內容可以請 Claude 讀回本機。

> ⚠️ `overleaf-mcp` 是第三方套件，會用你的 Overleaf 帳密操作瀏覽器。建議為課程另外使用一組密碼。如果 Overleaf 改版導致它失效，就改用方法 A。

## 驗證

```bash
openspec validate add-ieee-conference-paper --strict   # → valid
bash scripts/build.sh                                  # → OK: dist/paper.pdf, dist/overleaf-upload.zip
```

本機編譯需要：`tlmgr install ieeetran cite xurl courier times psnfss`。

## Spec-Driven 流程

`/opsx:propose`（proposal → specs → design → tasks）→ `/opsx:apply`（撰寫 LaTeX、建置、MCP 同步）→ 驗收 → `openspec archive add-ieee-conference-paper`（併入 `openspec/specs/`）。

## 待補（需組員確認）

- [ ] `paper/main.tex` 的作者姓名、系所、學校、email（目前是 placeholder）
- [x] 上傳 Overleaf 後，把分享連結貼到本 README 最上方
- [ ] 確定投稿會議後，依 CFP 調整頁數限制與 `\IEEEoverridecommandlockouts`／版權聲明
