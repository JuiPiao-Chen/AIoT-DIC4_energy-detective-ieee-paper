# Proposal：Energy Detective IEEE 會議論文初稿

## Why

DIC3 已用 OpenSpec 把期末專題 **Energy Detective：建築用電異常調查 AI Agent** 重構成 A–F、5 cores／3 trade-offs／10 details、Introduction 與 Related Work，以及五個 capability 的規格。這些內容仍是中文 Markdown，分散在多個檔案，不是可投稿的論文格式。

DIC4 要把它們整合成一篇 **IEEE conference 格式的英文論文初稿**，放到 Overleaf 方便組員共同編修，並用 MCP 讓 AI 助手（Claude Code）能直接讀寫 Overleaf 專案，取代手動複製貼上。論文本身也採 spec-driven 管理：每個章節的內容要求、不可越界的主張（無實測結果）先寫成規格，再寫 LaTeX，最後以 tasks 逐項驗收。

## What Changes

- 新增 `paper/`：IEEEtran conference 模板的 `main.tex`、`refs.bib`，以 TikZ 重繪英文系統架構圖，含 Algorithm 1 與評估設計表。
- 新增 `scripts/build.sh`：本機用 latexmk 編譯 PDF，並打包成可直接上傳 Overleaf 的 zip。
- 新增 `.mcp.json`：專案層級註冊 `overleaf-mcp`（免費版可用，以瀏覽器自動化同步），帳密只從環境變數讀取。
- 新增 `README.md`：作業對應表、Overleaf 上傳步驟、MCP 使用步驟、驗證指令。

## Capabilities

### New Capabilities

- `paper-structure`：IEEE conference 論文的章節、圖表、演算法與參考文獻格式要求。
- `paper-content-integrity`：Proposal 階段的主張邊界；不得出現實測數值、節電或故障判定，所有引用須可回查。
- `overleaf-mcp-sync`：以 zip 上傳或 overleaf-mcp 把 `paper/` 同步到 Overleaf 免費版專案。
- `github-delivery`：repo 結構、編譯與 OpenSpec 驗證，讓他人可重現 PDF。

### Modified Capabilities

無（DIC3 的五個系統 capability 是論文的「內容來源」，本 change 不修改它們）。

## Impact

- 只新增 DIC-4 檔案，不修改 DIC3 repo 與組內 repo。
- 論文內容與 DIC3 文件的對應關係見 `design.md` D2。
- 需要使用者自己提供 Overleaf 帳密（環境變數），不寫入 repo。
