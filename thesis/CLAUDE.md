# 论文写作约束（SWUN 版式1 DOCX 构建契约）

本项目最终用 swun-thesis-docx-banshi1 skill 导出 Word。
以下约束违反任何一条会导致 DOCX 构建硬失败，写作时必须遵守。

## 图表铁律

1. 每个 figure/table 环境必须同时有题注和 `\label`：
   - 图用 `fig:` 前缀，表用 `tab:` 前缀（如 `\label{fig:arch}`）
   - label 全文唯一，禁止重复
2. 题注优先用双语宏：`\bilingualcaption{中文标题}{English Title}`
   - 英文参数禁止留空
   - 单语场景才允许 `\caption{中文标题}`
3. 实验图（fig_3_*、fig_4_* 命名）必须存在 PNG 版本；
   `\includegraphics` 不得只有 PDF 资源
4. 表格一律三线表（booktabs：`\toprule`/`\midrule`/`\bottomrule`），
   题注放表格上方

## 编号与引用铁律

5. 禁止手写任何编号：章节号、图表号、`\paragraph` 序号都由模板
   和构建流程生成；正文引用一律 `\ref{...}`/`\eqref{...}`
6. 参考文献只走 `backmatter/references.bib` + `\cite{...}`，
   禁止手敲文献条目；bib 条目不要依赖 DOI 字段排版
   （最终输出会移除 DOI 超链接）

## 构建纪律

- 改完 .tex 先 `xelatex` 编译通过，再考虑导出 Word
- 构建命令不修改任何 .tex 源文件，放心运行
