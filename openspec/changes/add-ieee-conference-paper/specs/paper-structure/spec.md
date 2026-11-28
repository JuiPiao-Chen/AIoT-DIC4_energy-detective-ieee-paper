# Spec Delta

## Purpose

定義 Energy Detective 會議論文初稿的格式與章節，使其符合 IEEE conference 投稿慣例，且可在 Overleaf 免費版直接編譯。

## ADDED Requirements

### Requirement: IEEE conference 模板
論文 SHALL 使用 `\documentclass[conference]{IEEEtran}`，英文撰寫，雙欄排版，並以 `IEEEtran.bst` 產生參考文獻。

#### Scenario: Overleaf 編譯
- **WHEN** 將 `paper/` 打包的 zip 上傳至 Overleaf 並以 pdfLaTeX 編譯
- **THEN** 不需額外安裝 class 或套件即可產生 PDF，且無 undefined reference

### Requirement: 章節完整
論文 SHALL 依序包含 Title、Author block、Abstract、Index Terms、Introduction、Related Work、Design Principles、Proposed System、Evaluation Design、Discussion and Limitations、Conclusion、References。

#### Scenario: 章節檢查
- **WHEN** 檢視 `main.tex` 的 `\section` 清單
- **THEN** 上述章節皆存在且順序一致

### Requirement: Abstract 結構
Abstract SHALL 依 A–F 結構（Attention、But、Cure、Development、Experiments、Findings）撰寫，長度介於 150 至 250 英文字，並附 4 至 8 個 Index Terms。

#### Scenario: 字數
- **WHEN** 計算 abstract 環境內的英文字數
- **THEN** 介於 150 與 250 之間

### Requirement: 圖表與演算法
論文 SHALL 至少包含一張英文系統架構圖（八模組）、一個 Algorithm（受限調查流程）、一張 Related Work 比較表與一張評估設計表；所有圖表 MUST 在內文以 `\ref` 引用。

#### Scenario: 引用檢查
- **WHEN** 編譯完成
- **THEN** 每個 `\label` 為 fig／tab／alg 的物件至少被 `\ref` 一次
