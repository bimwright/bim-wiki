---
title: "bim-wiki"
updated: 2026-11-30
---

<p align="center">
  <img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" width="360" />
</p>

<p align="center">
  English · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a>
</p>

---

# bim-wiki

> **bim-wiki** is a public BIM knowledge base (CC-BY-SA 4.0). Start with the [index](index.md) for source summaries and fillable templates. Each template identifies its source version, scope and draft status.

I started writing these notes for myself. Every BEP meant cross-referencing ISO 19650 against four Vietnamese decisions (QĐ 347, QĐ 348, QĐ 1057, QĐ 2500) to figure out which term actually applied to the project in front of me — and every time I closed the laptop, I forgot the mapping.

This is that mapping, written down.

**bim-wiki** is a curated BIM knowledge base with Vietnamese-first summaries of ISO 19650 Parts 1–6 and Vietnamese BIM sources. The legal map covers Luật 135/2025, NĐ 217/212, TT 34/36/38/39, QĐ 1986/QĐ-BXD (2026, replacing QĐ 348/2021), sanctions, sector guidance and three provinces. Historical pages remain linked to their successors; concept pages connect the sources to practice.

**83 wiki pages**, including the index and **13 fillable Markdown templates**; excludes the four READMEs and NOTICE. Templates: four current QĐ 1986/2026 forms (EIR, Pre-BEP, BEP, RACI), four local Quảng Ngãi forms, and five legacy QĐ 348/2021 forms (kept marked superseded). Source summaries are paraphrased; CC-BY-SA 4.0 covers original contributions. Buy normative ISO text from iso.org.

## Who this is for

- BIM practitioners in Vietnam juggling ISO 19650 and the domestic regulations in the same document.
- Coordinators writing EIRs / Pre-BEPs / BEPs against QĐ 1986/2026 (or maintaining legacy QĐ 348/2021 templates).
- Students and engineers who keep losing track of what term means what (LOIN vs LOD, PIM vs AIM, federation vs aggregation, CDE states vs revision states).
- AI agents that need BIM domain grounding — the pages are written so both humans and LLMs can read them.

## What's inside

- **`summary_*.md`** — chapter-level summaries of source documents (each ISO 19650 part, each Vietnamese source document).
- **Templates** — [`index.md#templates`](index.md#templates): complete source forms with placeholders, operational tables and self-checks. Check territory, source version and supersession status before use.
- **Vietnam legal tracker** — [`vn-bim-legal-watch.md`](vn-bim-legal-watch.md): source dependencies, replacements and open verification items, reviewed 2026-11-30. ISO lifecycle dates remain those of their own tracker.
- **Concept pages** — `cde.md`, `eir.md`, `pim.md`, `loin.md`, `bep.md`, `lod-vn.md`, and ~13 more. One topic per page, cross-linked.
- **VN-specific deltas** — `lod-vn.md`, `bim-applicability-matrix-vn.md`, `bep-template-qd348-variants.md`: where Vietnamese practice differs from ISO, and why.
- **`iso-19650.md`** — parent page for the series.
- **`index.md`** — master catalog.

## How to read

Start with [`index.md`](index.md) for the full catalog, or jump straight to a concept page if you already know what you're looking for.

### Source-attribution tags

Every page carries tags so you know what evidence each statement has behind it:

- `[ISO-CORE:verified]` — cross-checked against the raw ISO text (we hold a local reference copy; only the *fact* is re-expressed here, not the wording).
- `[ISO-CORE:structure]` — follows ISO clause structure but not verbatim-verified.
- `[VN-BXD:verified]` — cross-checked against the Vietnamese source PDF.
- `[VN-CP:verified]`, `[VN-QH:verified]`, `[VN-BQP:verified]`, `[VN-LOCAL:verified]` identify the checked source authority. `[VN-DRAFT:verified]` means a draft was read, not adopted.
- `[COMMENTARY]` — bimwright's synthesis or comparison.
- `[INFERRED]` — logical deduction not directly stated in any source.

If a claim matters for your project, trace it to the tagged source before you rely on it.

## License & attribution

Licensed **CC-BY-SA 4.0** — see [`LICENSE`](LICENSE).

The license covers bimwright's **original contributions**: summaries, paraphrases, selection, arrangement, commentary. It does **not** grant rights over the underlying source standards. See [`NOTICE.md`](NOTICE.md) for the per-source policy — which sources are paraphrased under fair-use / fair-dealing, which are Vietnamese government works (public), and which still belong to the original rights-holder.

If you need normative ISO text, buy it from iso.org. This wiki is not a substitute.

## Contributing

Open an issue for a new page or a correction. For pull requests — see [`NOTICE.md`](NOTICE.md). Key rule: **paraphrase, don't paste.** Verbatim extracts from licensed standards get rejected, even if the edit is well-intended and the content is correct. The dual-tier model only works if the public tier stays clean.

---

## bimwright

Open-source tools connecting AI assistants to BIM and CAD applications.

The name **bimwright** combines **BIM** with **wright**, an old word for a maker or builder—as in *shipwright*.

Part of the [bimwright](https://github.com/bimwright) family —
[rvt-mcp](https://github.com/bimwright/rvt-mcp) · [dwg-mcp](https://github.com/bimwright/dwg-mcp) · [nwd-mcp](https://github.com/bimwright/nwd-mcp) · [ipt-mcp](https://github.com/bimwright/ipt-mcp) · bim-wiki (this repo).

---

<p align="center">
  A <a href="https://github.com/bimwright">bimwright</a> project —
  <a href="https://github.com/bimwright"><img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" height="24" align="middle" /></a>
</p>
