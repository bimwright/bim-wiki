---
title: "bim-wiki"
updated: 2026-11-30
---

<p align="center">
  <img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" width="360" />
</p>

<p align="center">
  <a href="README.md">English</a> · <a href="README.vi.md">Tiếng Việt</a> · 简体中文 · <a href="README.ja.md">日本語</a>
</p>

---

# bim-wiki

> **bim-wiki** 是公开的 BIM 知识库（CC-BY-SA 4.0）。从[索引](index.md)查找来源摘要和可填写模板。每份模板都标明来源版本、适用范围和草案状态。

我一开始写这些 note 是给自己看的。每次写 BEP，都要把 ISO 19650 跟 4 个越南决定（QĐ 347、QĐ 348、QĐ 1057、QĐ 2500）交叉对照，才能搞清楚某个术语到底对应项目里的哪一个概念 — 然后合上电脑的那一刻，mapping 就又忘光了。

这个 repo 就是把那个 mapping 写下来。

**bim-wiki** 是以越南语为主的 BIM 知识库，汇总 ISO 19650 第 1–6 部分及越南 BIM 来源。法规导览涵盖 Luật 135/2025、NĐ 217/212、TT 34/36/38/39、QĐ 1986/QĐ-BXD（2026 年，替代 QĐ 348/2021）、处罚、专业领域指引和三个省的文件。历史页面保留并链接至后继文件；概念页连接来源与实践。

**83 个 wiki 页面**，含索引和 **13 份可填写的 Markdown 模板**；不计四份 README 和 NOTICE。模板包括现行 QĐ 1986/2026 的四份（EIR、Pre-BEP、BEP、RACI）、Quảng Ngãi 的四份，以及保留并标注替代关系的历史 QĐ 348/2021 五份。摘要以转述为主；CC-BY-SA 4.0 适用于原创贡献。ISO 规范原文请从 iso.org 购买。

## 这个仓给谁看

- 在越南做 BIM 的从业者，手里同时拿着 ISO 19650 和越南国内法规。
- 按 QĐ 1986/2026 模板（或维护历史 QĐ 348/2021 项目）写 EIR / Pre-BEP / BEP 的协调员。
- 总记不住哪个术语对应哪个概念的学生和工程师（LOIN vs LOD、PIM vs AIM、federation vs aggregation、CDE states vs revision states）。
- 需要 BIM 领域 grounding 的 AI agent — 所有页都写成"人和 LLM 都能读"的样子。

## 里面都有什么

- **`summary_*.md`** — 每份源文档的章节级摘要（ISO 19650 的每一个 Part、越南的每一份 QĐ / Luật / NĐ / TT）。
- **Templates** — [`index.md#templates`](index.md#templates)：保留完整源表结构，提供占位符、运行表和自检项。使用前核对地区、来源版本及替代状态。
- **越南法规跟踪** — [`vn-bim-legal-watch.md`](vn-bim-legal-watch.md)：来源依赖、替代关系与待验证事项，核对日期 2026-11-30；ISO 生命周期沿用其专用跟踪页的日期。
- **概念页** — `cde.md`、`eir.md`、`pim.md`、`loin.md`、`bep.md`、`lod-vn.md`，再加 ~13 个页。一页一个 topic，互相 cross-link。
- **VN delta 页** — `lod-vn.md`、`bim-applicability-matrix-vn.md`、`bep-template-qd348-variants.md`：越南实践跟 ISO 不一样的地方，以及为什么不一样。
- **`iso-19650.md`** — 系列的父页。
- **`index.md`** — 总 catalog。

## 怎么读

从 [`index.md`](index.md) 开始看完整 catalog，或者你知道自己要什么就直接跳到那页。

### 溯源标签

每一页都带标签，这样你知道每个命题背后有什么 evidence：

- `[ISO-CORE:verified]` — 跟 ISO 原文核对过（我们本地有一份参考副本；这里只是把 *事实* 重新表达，不是复制 wording）。
- `[ISO-CORE:structure]` — 沿用 ISO 的 clause 结构，但没有逐字核对。
- `[VN-BXD:verified]` — 跟越南源 PDF 核对过。
- `[VN-CP:verified]`、`[VN-QH:verified]`、`[VN-BQP:verified]`、`[VN-LOCAL:verified]` 标识已核对的来源机关。`[VN-DRAFT:verified]` 仅表示已阅读草案，不表示已颁布。
- `[COMMENTARY]` — bimwright 自己的综合 / 对比。
- `[INFERRED]` — 逻辑推导，原文没有直接写。

如果某个命题对你的项目很关键，用它之前先 trace 回 tag 对应的 source。

## License & attribution

**CC-BY-SA 4.0** — 见 [`LICENSE`](LICENSE)。

这个 license 覆盖 bimwright 的**原创贡献**：摘要、paraphrase、挑选、编排、commentary。它**不**授权你用原始标准文本。详细的 per-source 政策看 [`NOTICE.md`](NOTICE.md) — 哪些源是按 fair-use / fair-dealing paraphrase 的、哪些是越南政府公开文件（公有）、哪些还是原权利人的。

要 ISO 规范原文，去 iso.org 买。这个 wiki 不是替代。

## Contributing

开 issue 提新页面或者报错。PR 先看 [`NOTICE.md`](NOTICE.md)。核心规则：**paraphrase，不要 paste。** 从有版权的标准里逐字摘的东西会被 reject，哪怕 edit 是善意的、内容是对的。dual-tier 模式只有在 public tier 保持干净的时候才工作。

---

## bimwright

连接 AI 助手与 BIM、CAD 应用的开源工具。

**bimwright** 这个名字由 **BIM** 和 **wright** 组成。wright 是英语中表示制作者或建造者的旧词，如 *shipwright*（造船工）。

属于 [bimwright](https://github.com/bimwright) 家族 —
[rvt-mcp](https://github.com/bimwright/rvt-mcp) · [dwg-mcp](https://github.com/bimwright/dwg-mcp) · [nwd-mcp](https://github.com/bimwright/nwd-mcp) · [ipt-mcp](https://github.com/bimwright/ipt-mcp) · bim-wiki（这个仓）。

---

<p align="center">
  一个 <a href="https://github.com/bimwright">bimwright</a> 项目 —
  <a href="https://github.com/bimwright"><img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" height="24" align="middle" /></a>
</p>
