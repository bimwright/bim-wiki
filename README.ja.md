---
title: "bim-wiki"
updated: 2026-11-30
---

<p align="center">
  <img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" width="360" />
</p>

<p align="center">
  <a href="README.md">English</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.zh-CN.md">简体中文</a> · 日本語
</p>

---

# bim-wiki

> **bim-wiki** は公開のBIMナレッジベース（CC-BY-SA 4.0）です。[索引](index.md)から資料の要約と記入用テンプレートを探せます。各テンプレートには資料の版、適用範囲、草案の状態を明記しています。

これらのノートは自分のために書き始めました。BEP（BIM実行計画）を作成するたびに、ISO 19650と4つのベトナム決定（QĐ 347、QĐ 348、QĐ 1057、QĐ 2500）を相互参照して、今直面しているプロジェクトに実際に適用される用語を特定する必要がありました。そしてラップトップを閉じるたびに、そのマッピングを忘れてしまいました。

これが、書き留めたそのマッピングです。

**bim-wiki** は、ISO 19650 パート1〜6とベトナムの BIM 資料をベトナム語中心でまとめたナレッジベースです。法令案内は Luật 135/2025、NĐ 217/212、TT 34/36/38/39、QĐ 1986/QĐ-BXD（2026年、QĐ 348/2021 を置換）、罰則、専門分野の指針、3省の文書を扱います。過去のページを保持し後継文書へリンクするとともに、概念ページから実務につなぎます。

**83のwikiページ**に、索引と**記入可能なMarkdownテンプレート13件**を含みます。4言語のREADMEとNOTICEは数に含めません。内訳は現行のQĐ 1986/2026の4件（EIR・Pre-BEP・BEP・RACI）、Quảng Ngãiの4件、および置換済み履歴として保持するQĐ 348/2021の5件です。要約は原文を言い換えたもので、CC-BY-SA 4.0は独自の貢献に適用されます。ISOの規範的原文はiso.orgで購入してください。

## 対象読者

- 同じ文書内でISO 19650と国内規制の両方を扱っているベトナムのBIM実務者
- QĐ 1986/2026テンプレート（または旧QĐ 348/2021履歴案件）に基づいてEIR / Pre-BEP / BEPを作成しているコーディネーター
- どの用語が何を意味するのか（LOIN vs LOD、PIM vs AIM、フェデレーション vs アグリゲーション、CDE状態 vs 改訂状態）を見失いがちな学生やエンジニア
- BIMドメインの知識基盤を必要とするAIエージェント — 各ページは人間とLLMの両方が読めるように書かれています

## 内容

- **`summary_*.md`** — ソース文書（各ISO 19650パート、各ベトナム資料）の章レベルの要約
- **Templates** — [`index.md#templates`](index.md#templates)：元資料の項目・運用表を保持し、プレースホルダーと自己点検項目を備えています。地域、資料の版、置換状態を確認して選びます。
- **ベトナム法令トラッカー** — [`vn-bim-legal-watch.md`](vn-bim-legal-watch.md)：資料の依存関係、後継関係、未確認事項を記録。確認日2026-11-30。ISOのライフサイクルは専用トラッカーの確認日を保持します。
- **概念ページ** — `cde.md`、`eir.md`、`pim.md`、`loin.md`、`bep.md`、`lod-vn.md`、および他約13ページ。各ページ1トピック、相互リンク
- **ベトナム固有の差異** — `lod-vn.md`、`bim-applicability-matrix-vn.md`、`bep-template-qd348-variants.md`：ベトナムの実務がISOと異なる点とその理由
- **`iso-19650.md`** — シリーズの親ページ
- **`index.md`** — マスターカタログ

## 読み方

完全なカタログは[`index.md`](index.md)から始めるか、探しているものがすでにわかっている場合は概念ページに直接ジャンプしてください。

### ソース帰属タグ

各ページにはタグが付いており、各記述の背後にある根拠がわかります：

- `[ISO-CORE:verified]` — 生のISOテキストと照合済み（ローカルにリファレンスコピーを保持しています。ここで表現されているのは事実のみであり、文言ではありません）
- `[ISO-CORE:structure]` — ISOの節構造に従っていますが、逐語的には検証されていません
- `[VN-BXD:verified]` — ベトナム語のソースPDFと照合済み
- `[VN-CP:verified]`、`[VN-QH:verified]`、`[VN-BQP:verified]`、`[VN-LOCAL:verified]`は確認した資料の機関を示します。`[VN-DRAFT:verified]`は草案を読んだことを示し、公布済みという意味ではありません。
- `[COMMENTARY]` — bimwrightの総合または比較
- `[INFERRED]` — どのソースにも直接記載されていない論理的推論

ある主張がプロジェクトにとって重要な場合は、それを信頼する前にタグ付けされたソースまでトレースしてください。

## ライセンスと帰属

ライセンスは**CC-BY-SA 4.0**です — [`LICENSE`](LICENSE)を参照してください。

このライセンスはbimwrightの**独自の貢献**（要約、パラフレーズ、選択、構成、解説）を対象としています。基礎となるソース標準に対する権利を付与するものでは**ありません**。ソースごとのポリシーについては[`NOTICE.md`](NOTICE.md)を参照してください。どのソースがフェアユース/フェアディーリングに基づいてパラフレーズされているか、どれがベトナム政府の著作物（パブリックドメイン）か、どれが元の権利者に帰属するかが記載されています。

規範的なISOテキストが必要な場合は、iso.orgから購入してください。このWikiはその代替品ではありません。

## コントリビューション

新しいページや修正についてはIssueを開いてください。プルリクエストについては[`NOTICE.md`](NOTICE.md)を参照してください。重要なルール：**パラフレーズし、貼り付けないでください。** ライセンスされた標準からの逐語的な引用は、たとえ編集が善意に基づき内容が正しくても、却下されます。二層モデルは、公開層がクリーンな状態を保つ場合にのみ機能します。

---

## bimwright

AI アシスタントと BIM・CAD アプリケーションをつなぐオープンソースのツール。

**bimwright** は **BIM** と **wright** を組み合わせた名前です。wright は、ものを作る人や建てる人を表す古い英語で、*shipwright*（船大工）などに使われます。

[bimwright](https://github.com/bimwright) ファミリーのプロジェクトです。
[rvt-mcp](https://github.com/bimwright/rvt-mcp) · [dwg-mcp](https://github.com/bimwright/dwg-mcp) · [nwd-mcp](https://github.com/bimwright/nwd-mcp) · [ipt-mcp](https://github.com/bimwright/ipt-mcp) · bim-wiki（このリポジトリ）。

---

<p align="center">
  <a href="https://github.com/bimwright">bimwright</a> のプロジェクト —
  <a href="https://github.com/bimwright"><img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" height="24" align="middle" /></a>
</p>
