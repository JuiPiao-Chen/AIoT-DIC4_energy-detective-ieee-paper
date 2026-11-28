# Spec Delta

## Purpose

專題仍在 Proposal 階段，論文必須清楚區分「設計」「假設」與「結果」，避免捏造實驗數值或過度宣稱。

## ADDED Requirements

### Requirement: 無實測結果
論文 MUST NOT 出現 Energy Detective 的實測準確率、MAE、命中率、節電量或故障判定；結果相關表格欄位 SHALL 標為 "TBM"（to be measured）。

#### Scenario: 評估表
- **WHEN** 讀者查看 Evaluation Design 的結果表
- **THEN** 所有 Energy Detective 相關數值格為 TBM，表註說明尚未執行實驗

### Requirement: 假設語氣
系統效益 SHALL 以設計目標或可否證假設（RQ1–RQ3）表述，並說明假設可能不成立時的結論處理方式。

#### Scenario: 貢獻段落
- **WHEN** Introduction 列出貢獻
- **THEN** 每項貢獻描述的是原型、格式或評估協議，而非已證實的效能提升

### Requirement: 合成示例標示
任何說明用數字 SHALL 明確標示為 illustrative，不得與 BDG2 實驗資料混用。

#### Scenario: 240 kWh 示例
- **WHEN** 論文以四小時 240 kWh 偏離說明事件合併
- **THEN** 同段落明示此為假設性示例，且偏離量不等於節電量

### Requirement: 引用可回查
外部數據（IEA、BDG2、LBNL 等）SHALL 以 `\cite` 標註並列於 `refs.bib`，每筆 bib 至少含作者／機構、年份與 URL 或 DOI 或 arXiv 編號；引用來源 MUST 與 DIC3 `proposal_source.md` §6 一致。

#### Scenario: 編譯後檢查
- **WHEN** 執行 bibtex
- **THEN** 無 "I didn't find a database entry" 警告
