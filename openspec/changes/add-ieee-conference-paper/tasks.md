# Tasks

## 1. 環境

- [x] 1.1 `openspec init --tools claude,antigravity`，config.yaml 寫入專案限制；驗證：`openspec list` 顯示本 change
- [x] 1.2 本機安裝 IEEEtran（`tlmgr install ieeetran cite`）；驗證：`kpsewhich IEEEtran.cls` 有路徑

## 2. 論文內容（paper-structure、paper-content-integrity）

- [x] 2.1 建立 `paper/main.tex` IEEEtran conference 骨架與 author block；驗證：可編譯
- [x] 2.2 Abstract（A–F，150–250 字）＋Index Terms；驗證：字數檢查
- [x] 2.3 I. Introduction（G–L：動機、However、文獻、限制、研究問題、三項貢獻）；驗證：貢獻皆為假設語氣
- [x] 2.4 II. Related Work＋比較表（Table I）；驗證：五篇 AI 文獻與領域來源皆有 `\cite`
- [x] 2.5 III. Design Principles（5 cores、3 trade-offs）
- [x] 2.6 IV. Proposed System：TikZ 架構圖（Fig. 1）、工具表、B0/B1 與門檻公式、Algorithm 1
- [x] 2.7 V. Evaluation Design：RQ1–RQ3、選樣、注入、10 案例、三組對照、結果表（全 TBM）
- [x] 2.8 VI. Discussion & Limitations、VII. Conclusion
- [x] 2.9 `paper/refs.bib` 依 DIC3 §6 建立 [A1]–[A5]、[D1]–[D9]；驗證：bibtex 無缺漏

## 3. 建置與 Overleaf（overleaf-mcp-sync）

- [x] 3.1 `scripts/build.sh`：latexmk → `dist/paper.pdf`，打包 `dist/overleaf-upload.zip`；驗證：腳本退出碼 0
- [x] 3.2 `.mcp.json` 註冊 overleaf-mcp，帳密走環境變數；`.gitignore` 排除 `.env`
- [x] 3.3 上傳 zip 到 Overleaf 並編譯成功，Overleaf 連結寫入 README（使用者執行）
- [ ] 3.4 以 overleaf-mcp 完成一次「本機修改 → 推送 → Overleaf 編譯」並截圖（使用者執行，需可開瀏覽器視窗的環境）

## 4. GitHub 交付（github-delivery）

- [x] 4.1 README：作業對應、MCP／Overleaf 步驟、驗證指令
- [x] 4.2 `openspec validate add-ieee-conference-paper --strict` 通過
- [x] 4.3 git commit，建立 GitHub repo 並 push（使用者確認 repo 名稱後執行）
