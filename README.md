---
title: "bim-wiki"
updated: 2026-12-01
---

<p align="center">
  <img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" width="320" />
</p>

<h1 align="center">bim-wiki</h1>

<p align="center">
  Curated bilingual BIM knowledge base covering ISO 19650 Parts 1-6 and Vietnam BIM regulations (CC-BY-SA 4.0).
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-CC--BY--SA%204.0-blue.svg" alt="license" /></a>
  <a href="index.md"><img src="https://img.shields.io/badge/wiki-83%20pages-186BFF" alt="83 wiki pages" /></a>
  <a href="index.md#templates"><img src="https://img.shields.io/badge/templates-13%20fillable-6C47FF" alt="13 fillable templates" /></a>
</p>

<p align="center">
  English | <a href="README.vi.md">Tiếng Việt</a> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a>
</p>

## Overview

`bim-wiki` is a public, Vietnamese-first BIM knowledge base that maps ISO 19650 Parts 1-6 onto Vietnam construction and BIM regulations so engineers, coordinators, and AI agents can cross-reference BEP, EIR, CDE, LOIN, and LOD requirements without losing source provenance.

The legal map tracks Luat 135/2025 (Luật 135/2025), ND 217/2026, ND 212/2026, TT 34/36/38/39 (2026), and QD 1986/QD-BXD (QĐ 1986/2026, replacing legacy QD 348/2021), along with sanctions, sector rules, and provincial guidance. Historical pages stay linked to their successors.

| Aspect | Details |
|---|---|
| Scope | ISO 19650 Parts 1-6 and Vietnam BIM regulatory landscape |
| Scale | 83 wiki pages (including `index.md` and 13 fillable Markdown templates) |
| Active templates | 4 current QĐ 1986/2026 forms (EIR, Pre-BEP, BEP, RACI) and 4 Quảng Ngãi local forms |
| Legacy templates | 5 superseded QĐ 348/2021 forms retained for pre-2026-11-18 project records |
| Legal tracker | [vn-bim-legal-watch.md](vn-bim-legal-watch.md), reviewed 2026-11-30 |
| Audience | BIM practitioners, BIM coordinators, students, and LLM/AI agents |
| License | CC-BY-SA 4.0 for original summaries, templates, and commentary ([NOTICE.md](NOTICE.md)) |

## What Is Inside

All 83 wiki pages live as flat Markdown files at the repository root (excluding the four `README*.md` files and `NOTICE.md`):

| Category | Count | Examples and scope |
|---|---:|---|
| Source summaries (`summary_*.md`) | 42 | Chapter-level summaries of ISO 19650 Parts 1-6, Vietnam laws, decrees, circulars, decisions, sector rules, and 3 provinces |
| Fillable templates (`template-*.md`) | 13 | Source-backed EIR, Pre-BEP, BEP, RACI, CDE registration, and acceptance forms with placeholders and self-checks |
| Concept pages | 19 | One topic per page (`cde.md`, `eir.md`, `bep.md`, `pim.md`, `aim.md`, `loin.md`, `lod-vn.md`, `midp-tidp.md`, `federation.md`) |
| Comparisons and VN deltas | 3 | `pas-1192-mapping.md`, `bep-template-qd348-variants.md`, `pre-bep-template-qd348-variants.md` |
| Trackers and syntheses | 4 | `vn-bim-legal-watch.md`, `iso-19650-revision-watch.md`, `vn-bim-landscape.md`, `bim-applicability-matrix-vn.md` |
| Index and series entity | 2 | `index.md` (master catalog) and `iso-19650.md` (parent page for the ISO 19650 series) |

## Quick Start

- **Browse the catalog:** open [index.md](index.md) for all 83 pages grouped by entities, concepts, comparisons, trackers, summaries, templates, and syntheses.
- **Check project BIM applicability in Vietnam:** start at [bim-applicability-matrix-vn.md](bim-applicability-matrix-vn.md), then verify source versions and replacement chains in [vn-bim-legal-watch.md](vn-bim-legal-watch.md).
- **Draft EIR, Pre-BEP, BEP, or RACI documents:** pick a form from [index.md#templates](index.md#templates). Use the QĐ 1986/2026 set for current projects, Quảng Ngãi forms only for local scope, and QĐ 348/2021 forms only when auditing legacy records before 2026-11-18.
- **Ground an AI agent:** load [index.md](index.md) first, then follow flat `[[slug]]` links to specific summaries or concept pages.

## Source Attribution

Every wiki page carries provenance tags so readers can verify the evidence behind each statement before relying on it in a contract or delivery plan:

- `[ISO-CORE:verified]` - cross-checked against the ISO text (only facts are paraphrased, never verbatim wording).
- `[ISO-CORE:structure]` - follows ISO clause structure without verbatim verification.
- `[VN-BXD:verified]` - cross-checked against the Vietnamese Ministry of Construction PDF source.
- `[VN-CP:verified]`, `[VN-QH:verified]`, `[VN-BQP:verified]`, `[VN-LOCAL:verified]` - identifies the verified issuing authority (Government, National Assembly, Ministry of Defense, or provincial authority).
- `[VN-DRAFT:verified]` - confirms a draft consultation document was read, not enacted law.
- `[COMMENTARY]` - bimwright synthesis, comparison, or operational notes.
- `[INFERRED]` - logical deduction not directly stated in a single source.

## Key Entry Points

| Entry point | Purpose |
|---|---|
| [index.md](index.md) | Master catalog of all 83 wiki pages |
| [vn-bim-legal-watch.md](vn-bim-legal-watch.md) | Vietnam BIM legal tracker, replacement chains, and open verification items (reviewed 2026-11-30) |
| [vn-bim-landscape.md](vn-bim-landscape.md) | Map of central, sectoral, provincial, and draft Vietnam BIM documents |
| [bim-applicability-matrix-vn.md](bim-applicability-matrix-vn.md) | Obligations, exemptions, transitions, CDE, cost, and data rules for Vietnam projects |
| [summary_qd-1986.md](summary_qd-1986.md) | Summary of QĐ 1986/QĐ-BXD (2026-11-18), the current general BIM guidance replacing QĐ 348/2021 |
| [iso-19650.md](iso-19650.md) | Parent page for ISO 19650 Parts 1-6 and lifecycle trackers |
| [index.md#templates](index.md#templates) | All 13 fillable Markdown templates (QĐ 1986/2026, Quảng Ngãi 2026, legacy QĐ 348/2021) |
| [cde.md](cde.md), [eir.md](eir.md), [bep.md](bep.md), [loin.md](loin.md) | Core ISO 19650 concept pages mapped to Vietnam practice |
| [NOTICE.md](NOTICE.md) | Per-source copyright, paraphrase policy, and license boundaries |

## Contributing

Open an issue to propose a new page, report a regulatory update, or flag an error. Before opening a pull request, read [NOTICE.md](NOTICE.md).

Core rule: **paraphrase, do not paste.** Verbatim extracts from copyrighted standards (such as ISO 19650) are rejected even when well-intended and technically accurate. Cite the clause and write the explanation in your own words.

## The bimwright Family

| Repository | Scope | License |
|---|---|---|
| [rvt-mcp](https://github.com/bimwright/rvt-mcp) | Autodesk Revit 2022-2027 MCP gateway | Apache-2.0 |
| [dwg-mcp](https://github.com/bimwright/dwg-mcp) | Autodesk AutoCAD 2022-2027 MCP gateway | Apache-2.0 |
| [nwd-mcp](https://github.com/bimwright/nwd-mcp) | Autodesk Navisworks Manage 2022-2027 MCP gateway | Apache-2.0 |
| [ipt-mcp](https://github.com/bimwright/ipt-mcp) | Autodesk Inventor 2022-2027 MCP gateway | Apache-2.0 |
| [bim-wiki](https://github.com/bimwright/bim-wiki) | Bilingual BIM knowledge base (ISO 19650 and Vietnam BIM regulations) | CC-BY-SA 4.0 |

## License

Original contributions by bimwright (summaries, paraphrases, selection, arrangement, templates, and commentary) are licensed under **CC-BY-SA 4.0**. See [LICENSE](LICENSE).

This license does not grant rights over underlying copyrighted standards. See [NOTICE.md](NOTICE.md) for per-source attribution and fair-dealing policy. For normative ISO text, purchase official publications from [iso.org](https://www.iso.org/).
