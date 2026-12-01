---
title: "bim-wiki"
updated: 2026-12-01
---

<p align="center">
  <img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" width="320" />
</p>

<h1 align="center">bim-wiki</h1>

<p align="center">
  ISO 19650 パート 1-6 とベトナムの BIM 規制を体系化した公開ナレッジベース（CC-BY-SA 4.0）。
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-CC--BY--SA%204.0-blue.svg" alt="license" /></a>
  <a href="index.md"><img src="https://img.shields.io/badge/wiki-83%20pages-186BFF" alt="83 ページ" /></a>
  <a href="index.md#templates"><img src="https://img.shields.io/badge/templates-13%20fillable-6C47FF" alt="13 テンプレート" /></a>
</p>

<p align="center">
  <a href="README.md">English</a> | <a href="README.vi.md">Tiếng Việt</a> | <a href="README.zh-CN.md">简体中文</a> | 日本語
</p>

## 概要

`bim-wiki` は、ISO 19650 パート 1-6 とベトナムの建設および BIM 規制を対応付けたベトナム語中心の公開 BIM ナレッジベースです。実務者、BIM コーディネーター、AI エージェントが根拠を失わずに BEP、EIR、CDE、LOIN、LOD の要件を相互参照できます。

法令マップは Luật 135/2025、NĐ 217/2026、NĐ 212/2026、TT 34/36/38/39（2026 年）、および QĐ 1986/QĐ-BXD（2026 年、旧 QĐ 348/2021 を置換）に加え、罰則、専門分野の指針、3 省の文書を網羅します。過去のページも後継文書へリンクしたまま保持しています。

| 項目 | 内容 |
|---|---|
| 対象範囲 | ISO 19650 パート 1-6 およびベトナム BIM 規制体系 |
| 規模 | 83 の wiki ページ（`index.md` と記入可能な Markdown テンプレート 13 件を含む） |
| 現行テンプレート | QĐ 1986/2026 の 4 件（EIR、Pre-BEP、BEP、RACI）と Quảng Ngãi 地方の 4 件 |
| 履歴テンプレート | 2026-11-18 以前の案件確認向けに置換済み注記付きで保持する QĐ 348/2021 の 5 件 |
| 法令トラッカー | [vn-bim-legal-watch.md](vn-bim-legal-watch.md)（確認日 2026-11-30） |
| 想定読者 | ベトナムの BIM 実務者、コーディネーター、学生、LLM / AI エージェント |
| ライセンス | 独自要約、テンプレート、解説は CC-BY-SA 4.0（詳細は [NOTICE.md](NOTICE.md)） |

## 収録内容

全 83 の wiki ページはリポジトリ直下にフラットな Markdown ファイルとして配置しています（4 言語の `README*.md` と `NOTICE.md` は除外）：

| 種別 | 件数 | 主な内容 |
|---|---:|---|
| 資料要約（`summary_*.md`） | 42 | ISO 19650 パート 1-6、ベトナムの法律、政令、通達、決定、分野別指針、3 省文書の章単位要約 |
| 記入用テンプレート（`template-*.md`） | 13 | プレースホルダーと自己点検項目を備えた EIR、Pre-BEP、BEP、RACI、CDE 登録、検収様式 |
| 概念ページ | 19 | 1 ページ 1 トピック（`cde.md`、`eir.md`、`bep.md`、`pim.md`、`aim.md`、`loin.md`、`lod-vn.md`、`midp-tidp.md`、`federation.md`） |
| 比較とベトナム差異 | 3 | `pas-1192-mapping.md`、`bep-template-qd348-variants.md`、`pre-bep-template-qd348-variants.md` |
| トラッカーと統合マップ | 4 | `vn-bim-legal-watch.md`、`iso-19650-revision-watch.md`、`vn-bim-landscape.md`、`bim-applicability-matrix-vn.md` |
| 索引とシリーズ親ページ | 2 | `index.md`（マスターカタログ）と `iso-19650.md`（ISO 19650 シリーズ親ページ） |

## クイックスタート

- **全体カタログを見る：** [index.md](index.md) からエンティティ、概念、比較、トラッカー、要約、テンプレート、統合ページ別の全 83 ページを探せます。
- **ベトナム案件の BIM 適用義務を確認する：** [bim-applicability-matrix-vn.md](bim-applicability-matrix-vn.md) を起点に、[vn-bim-legal-watch.md](vn-bim-legal-watch.md) で版と置換関係を確認してください。
- **EIR、Pre-BEP、BEP、RACI を作成する：** [index.md#templates](index.md#templates) から様式を選びます。現行案件は QĐ 1986/2026、地方要件は Quảng Ngãi、2026-11-18 以前の履歴案件のみ QĐ 348/2021 を参照してください。
- **AI エージェントの知識基盤に使う：** まず [index.md](index.md) を読み込み、フラットな `[[slug]]` リンクで該当の要約や概念ページへ辿ります。

## 出典帰属タグ

すべてのページに根拠タグを付与し、契約や納品計画で採用する前に出典を検証できるようにしています：

- `[ISO-CORE:verified]` - ISO 原文と照合済み（事実のみを独自の表現で言い換え、逐語転載は行いません）。
- `[ISO-CORE:structure]` - ISO の節構成に準拠していますが、逐語照合は未実施です。
- `[VN-BXD:verified]` - ベトナム建設省の公式 PDF 資料と照合済みです。
- `[VN-CP:verified]`、`[VN-QH:verified]`、`[VN-BQP:verified]`、`[VN-LOCAL:verified]` - 確認済みの発出機関（政府、国会、国防省、地方自治体）を示します。
- `[VN-DRAFT:verified]` - 意見募集用の草案を確認したことを示し、公布済み法令ではありません。
- `[COMMENTARY]` - bimwright による比較分析または実務上の解説です。
- `[INFERRED]` - 単一の一次資料に直接記載されていない論理的推論です。

## 主な入口ページ

| 入口ページ | 役割 |
|---|---|
| [index.md](index.md) | 全 83 の wiki ページのマスターカタログ |
| [vn-bim-legal-watch.md](vn-bim-legal-watch.md) | ベトナム BIM 法令トラッカー、後継関係、未確認事項（確認日 2026-11-30） |
| [vn-bim-landscape.md](vn-bim-landscape.md) | ベトナムの中央、専門分野、地方、草案文書の全体マップ |
| [bim-applicability-matrix-vn.md](bim-applicability-matrix-vn.md) | 適用義務、例外、移行措置、CDE、費用、データ要件のマトリクス |
| [summary_qd-1986.md](summary_qd-1986.md) | QĐ 348/2021 を置換した現行一般指針 QĐ 1986/QĐ-BXD（2026-11-18）の要約 |
| [iso-19650.md](iso-19650.md) | ISO 19650 パート 1-6 の親ページおよび改訂トラッカー入口 |
| [index.md#templates](index.md#templates) | 全 13 件の記入可能な Markdown テンプレート（QĐ 1986/2026、Quảng Ngãi 2026、旧 QĐ 348/2021） |
| [cde.md](cde.md)、[eir.md](eir.md)、[bep.md](bep.md)、[loin.md](loin.md) | ベトナム実務と結び付けた ISO 19650 の主要概念ページ |
| [NOTICE.md](NOTICE.md) | 資料別の著作権方針、言い換え規約、ライセンス境界 |

## コントリビューション

新規ページの提案、法令改定の共有、誤記修正は Issue を作成してください。Pull Request を送る前に [NOTICE.md](NOTICE.md) を確認してください。

基本ルール：**言い換えのみ、貼り付け禁止。** 著作権保護下の規格（ISO 19650 など）からの逐語的な引用は、内容が正確であっても受け入れられません。条項番号を示し、自分の言葉で記述してください。

## bimwright ファミリー

| リポジトリ | 対象範囲 | ライセンス |
|---|---|---|
| [rvt-mcp](https://github.com/bimwright/rvt-mcp) | Autodesk Revit 2022-2027 MCP ゲートウェイ | Apache-2.0 |
| [dwg-mcp](https://github.com/bimwright/dwg-mcp) | Autodesk AutoCAD 2022-2027 MCP ゲートウェイ | Apache-2.0 |
| [nwd-mcp](https://github.com/bimwright/nwd-mcp) | Autodesk Navisworks Manage 2022-2027 MCP ゲートウェイ | Apache-2.0 |
| [ipt-mcp](https://github.com/bimwright/ipt-mcp) | Autodesk Inventor 2022-2027 MCP ゲートウェイ | Apache-2.0 |
| [bim-wiki](https://github.com/bimwright/bim-wiki) | バイリンガル BIM ナレッジベース（ISO 19650 およびベトナム BIM 規制） | CC-BY-SA 4.0 |

## ライセンス

bimwright による独自の貢献（要約、言い換え、選定、構成、テンプレート、解説）は **CC-BY-SA 4.0** の下で公開されています。詳細は [LICENSE](LICENSE) を参照してください。

このライセンスは、元となる著作権保護下の規格に対する権利を付与しません。資料別の扱いは [NOTICE.md](NOTICE.md) を参照してください。規範的な ISO 原文が必要な場合は [iso.org](https://www.iso.org/) から公式版を購入してください。
