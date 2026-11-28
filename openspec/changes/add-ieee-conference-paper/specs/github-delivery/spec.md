# Spec Delta

## Purpose

讓 DIC4 成果以 GitHub repo 交付，任何人 clone 後可重現 PDF 並驗證 OpenSpec 規格。

## ADDED Requirements

### Requirement: Repo 結構
repo SHALL 包含 `README.md`、`paper/`、`scripts/`、`openspec/`、`.mcp.json`，以及已編譯的 `dist/paper.pdf` 供直接檢視。

#### Scenario: 瀏覽 GitHub
- **WHEN** 助教打開 repo 首頁
- **THEN** README 第一屏可看到作業要求對應表、PDF 連結與 Overleaf 連結欄位

### Requirement: 可重現編譯
`scripts/build.sh` SHALL 以 latexmk 編譯 `paper/main.tex`，成功時輸出 `dist/paper.pdf`，失敗時以非零狀態結束。

#### Scenario: 乾淨環境
- **WHEN** 在安裝 TeX Live（含 IEEEtran）的環境執行 `bash scripts/build.sh`
- **THEN** 產生 `dist/paper.pdf` 與 `dist/overleaf-upload.zip`

### Requirement: 規格驗證
OpenSpec change SHALL 通過 `openspec validate add-ieee-conference-paper --strict`。

#### Scenario: 驗證
- **WHEN** 執行驗證指令
- **THEN** 回報 valid，無錯誤
