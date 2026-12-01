---
title: "bim-wiki"
updated: 2026-12-01
---

<p align="center">
  <img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" width="320" />
</p>

<h1 align="center">bim-wiki</h1>

<p align="center">
  精选双语 BIM 知识库，涵盖 ISO 19650 第 1-6 部分与越南 BIM 法规体系（CC-BY-SA 4.0）。
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-CC--BY--SA%204.0-blue.svg" alt="license" /></a>
  <a href="index.md"><img src="https://img.shields.io/badge/wiki-83%20pages-186BFF" alt="83 个 wiki 页面" /></a>
  <a href="index.md#templates"><img src="https://img.shields.io/badge/templates-13%20fillable-6C47FF" alt="13 份可填写模板" /></a>
</p>

<p align="center">
  <a href="README.md">English</a> | <a href="README.vi.md">Tiếng Việt</a> | 简体中文 | <a href="README.ja.md">日本語</a>
</p>

## 概览

`bim-wiki` 是公开的越南语优先 BIM 知识库，将 ISO 19650 第 1-6 部分与越南建筑及 BIM 法规体系进行映射，方便工程师、BIM 协调员和 AI Agent 在不丢失溯源依据的前提下对照 BEP、EIR、CDE、LOIN 与 LOD 要求。

法规导览覆盖 Luật 135/2025、NĐ 217/2026、NĐ 212/2026、TT 34/36/38/39（2026 年）及 QĐ 1986/QĐ-BXD（2026 年，替代历史 QĐ 348/2021），同时涵盖处罚、行业指引与三个省的文件。历史页面保留并链接至后继文件。

| 维度 | 说明 |
|---|---|
| 覆盖范围 | ISO 19650 第 1-6 部分与越南 BIM 法规体系 |
| 内容规模 | 83 个 wiki 页面（含 `index.md` 与 13 份可填写 Markdown 模板） |
| 现行模板 | 4 份 QĐ 1986/2026 模板（EIR、Pre-BEP、BEP、RACI）与 4 份 Quảng Ngãi 地方模板 |
| 历史模板 | 5 份 QĐ 348/2021 历史模板（已标注被替代，供 2026-11-18 前旧档核对） |
| 法规跟踪 | [vn-bim-legal-watch.md](vn-bim-legal-watch.md)，核对日期 2026-11-30 |
| 适用对象 | 越南 BIM 从业者、BIM 协调员、学生以及 LLM / AI Agent |
| 许可证 | 原创摘要、模板与评注采用 CC-BY-SA 4.0（详见 [NOTICE.md](NOTICE.md)） |

## 内容结构

全部 83 个 wiki 页面以扁平 Markdown 文件形式存放在仓库根目录（不含四份 `README*.md` 和 `NOTICE.md`）：

| 类别 | 数量 | 示例与范围 |
|---|---:|---|
| 来源摘要（`summary_*.md`） | 42 | ISO 19650 第 1-6 部分及越南法律、议定、通告、决定、行业指引与 3 个省的章节级摘要 |
| 可填写模板（`template-*.md`） | 13 | 带占位符与自检项的 EIR、Pre-BEP、BEP、RACI、CDE 注册与验收模板 |
| 概念页 | 19 | 一页一个主题（`cde.md`、`eir.md`、`bep.md`、`pim.md`、`aim.md`、`loin.md`、`lod-vn.md`、`midp-tidp.md`、`federation.md`） |
| 对比与越南差异页 | 3 | `pas-1192-mapping.md`、`bep-template-qd348-variants.md`、`pre-bep-template-qd348-variants.md` |
| 跟踪与综合页 | 4 | `vn-bim-legal-watch.md`、`iso-19650-revision-watch.md`、`vn-bim-landscape.md`、`bim-applicability-matrix-vn.md` |
| 索引与系列总页 | 2 | `index.md`（总目录）与 `iso-19650.md`（ISO 19650 系列父页） |

## 快速开始

- **浏览总目录：** 打开 [index.md](index.md) 查看全部 83 个页面，按实体、概念、对比、跟踪、摘要、模板与综合分类。
- **核对越南项目 BIM 适用性：** 从 [bim-applicability-matrix-vn.md](bim-applicability-matrix-vn.md) 入手，再在 [vn-bim-legal-watch.md](vn-bim-legal-watch.md) 核对版本与替代链。
- **编制 EIR、Pre-BEP、BEP 或 RACI：** 在 [index.md#templates](index.md#templates) 选择对应模板。新项目使用 QĐ 1986/2026 系列，地方项目按需核对 Quảng Ngãi 模板，QĐ 348/2021 模板仅用于 2026-11-18 前历史资料核对。
- **为 AI Agent 提供领域知识：** 先读取 [index.md](index.md)，再沿扁平 `[[slug]]` 链接跳转到具体摘要或概念页。

## 来源溯源标签

每个页面都带有溯源标签，便于在合同或交付计划采用前核对证据来源：

- `[ISO-CORE:verified]` - 已与 ISO 原文核对（仅以自有语言转述事实，不复制原文措辞）。
- `[ISO-CORE:structure]` - 遵循 ISO 条款结构，但未逐字核对。
- `[VN-BXD:verified]` - 已与越南建设部官方 PDF 源文件核对。
- `[VN-CP:verified]`、`[VN-QH:verified]`、`[VN-BQP:verified]`、`[VN-LOCAL:verified]` - 标识已核对的发文机关（政府、国会、国防部或地方机构）。
- `[VN-DRAFT:verified]` - 仅确认阅读过征求意见草案，不代表正式生效法规。
- `[COMMENTARY]` - bimwright 的综合对比或实务说明。
- `[INFERRED]` - 基于来源的逻辑推导，并非单一原文直接陈述。

## 核心入口

| 入口页面 | 用途 |
|---|---|
| [index.md](index.md) | 全部 83 个 wiki 页面的总目录 |
| [vn-bim-legal-watch.md](vn-bim-legal-watch.md) | 越南 BIM 法规跟踪表、替代关系与待验证事项（核对日期 2026-11-30） |
| [vn-bim-landscape.md](vn-bim-landscape.md) | 越南中央、行业、地方与草案 BIM 文件全景图 |
| [bim-applicability-matrix-vn.md](bim-applicability-matrix-vn.md) | 越南项目适用义务、例外、过渡条款、CDE、费用与数据规则速查 |
| [summary_qd-1986.md](summary_qd-1986.md) | QĐ 1986/QĐ-BXD（2026-11-18）摘要，替代 QĐ 348/2021 的现行 BIM 通用指南 |
| [iso-19650.md](iso-19650.md) | ISO 19650 第 1-6 部分父页与版本修订跟踪入口 |
| [index.md#templates](index.md#templates) | 全部 13 份可填写 Markdown 模板（QĐ 1986/2026、Quảng Ngãi 2026、历史 QĐ 348/2021） |
| [cde.md](cde.md)、[eir.md](eir.md)、[bep.md](bep.md)、[loin.md](loin.md) | 对接越南实践的核心 ISO 19650 概念页 |
| [NOTICE.md](NOTICE.md) | 分来源版权声明、转述政策与许可边界 |

## 参与贡献

请通过提交 Issue 建议新页面、补充法规动态或报告错误。提交 Pull Request 前请先阅读 [NOTICE.md](NOTICE.md)。

核心规则：**转述，不要粘贴。** 从受版权保护标准（如 ISO 19650）中逐字复制的内容即使出于善意且内容正确也会被拒绝。请标注条款编号并用自己的语言重写。

## bimwright 家族

| 仓库 | 定位 | 许可证 |
|---|---|---|
| [rvt-mcp](https://github.com/bimwright/rvt-mcp) | Autodesk Revit 2022-2027 MCP 网关 | Apache-2.0 |
| [dwg-mcp](https://github.com/bimwright/dwg-mcp) | Autodesk AutoCAD 2022-2027 MCP 网关 | Apache-2.0 |
| [nwd-mcp](https://github.com/bimwright/nwd-mcp) | Autodesk Navisworks Manage 2022-2027 MCP 网关 | Apache-2.0 |
| [ipt-mcp](https://github.com/bimwright/ipt-mcp) | Autodesk Inventor 2022-2027 MCP 网关 | Apache-2.0 |
| [bim-wiki](https://github.com/bimwright/bim-wiki) | 双语 BIM 知识库（ISO 19650 与越南 BIM 法规） | CC-BY-SA 4.0 |

## 许可证

bimwright 的原创贡献（摘要、转述、选题、编排、模板与评注）采用 **CC-BY-SA 4.0** 许可协议，详见 [LICENSE](LICENSE)。

本许可不授予底层受版权保护标准的任何权利。分来源说明与合理使用政策请见 [NOTICE.md](NOTICE.md)。如需 ISO 规范原文，请从 [iso.org](https://www.iso.org/) 购买官方版本。
