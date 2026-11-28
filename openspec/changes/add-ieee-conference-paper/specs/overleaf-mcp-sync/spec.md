# Spec Delta

## Purpose

在沒有 Overleaf Premium 的條件下，讓論文原始檔能放上 Overleaf，並讓 AI 助手透過 MCP 讀寫、編譯 Overleaf 專案。

## ADDED Requirements

### Requirement: zip 上傳備援
`scripts/build.sh` SHALL 產生 `dist/overleaf-upload.zip`，內含 `main.tex`、`refs.bib` 與所需圖檔，根目錄即為 `main.tex` 所在層級。

#### Scenario: 首次建立專案
- **WHEN** 使用者在 Overleaf 選擇 New Project → Upload Project 並上傳該 zip
- **THEN** Overleaf 自動將 `main.tex` 設為主文件並可編譯

### Requirement: MCP server 註冊
repo SHALL 提供專案層級 `.mcp.json`，註冊 `overleaf-mcp`（npx 啟動），帳密 MUST 以環境變數展開，不得寫入版本控制。

#### Scenario: 檢查設定
- **WHEN** 在 DIC-4 執行 `claude mcp list`
- **THEN** 列出 `overleaf-mcp`；`git grep` 找不到任何 Overleaf 密碼

### Requirement: MCP 同步流程
README SHALL 說明以 MCP 完成 login → list_projects → 推送 `paper/main.tex`、`paper/refs.bib` → Overleaf 編譯 → 下載 PDF 的步驟與對應提示詞。

#### Scenario: 修改後同步
- **WHEN** 本機修改 `paper/main.tex` 後要求 Claude 推送至 Overleaf 專案
- **THEN** Claude 呼叫 overleaf-mcp 寫入檔案並觸發編譯，失敗時回報錯誤而非宣稱成功
