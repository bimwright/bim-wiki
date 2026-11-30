---
title: "bim-wiki"
updated: 2026-11-30
---

<p align="center">
  <img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" width="360" />
</p>

<p align="center">
  <a href="README.md">English</a> · Tiếng Việt · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a>
</p>

---

# bim-wiki

> **bim-wiki** là kho tri thức BIM công khai (CC-BY-SA 4.0). Bắt đầu từ [index](index.md) để tìm summary nguồn và mẫu điền. Mỗi mẫu ghi rõ phiên bản nguồn, phạm vi và tình trạng dự thảo.

Mình bắt đầu viết mấy cái note này cho chính mình. Mỗi lần viết BEP là một lần phải tra chéo ISO 19650 với 4 quyết định (QĐ 347, QĐ 348, QĐ 1057, QĐ 2500) để hiểu thuật ngữ nào đang thực sự áp dụng cho dự án — và lần nào đóng máy xong là lần đó quên sạch mapping.

Cái repo này là cái mapping đó, được viết ra.

**bim-wiki** là kho tri thức BIM với summary tiếng Việt ISO 19650 Parts 1–6 và các nguồn BIM Việt Nam. Bản đồ pháp lý gồm Luật 135/2025, NĐ 217/212, TT 34/36/38/39, QĐ 1986/QĐ-BXD (2026, thay thế QĐ 348/2021), chế tài, hướng dẫn chuyên ngành và ba tỉnh. Trang lịch sử giữ liên kết sang văn bản kế nhiệm; các concept nối nguồn với thực hành.

**83 trang wiki**, gồm index và **13 mẫu Markdown điền được**; không tính bốn README và NOTICE. Bộ mẫu: bốn mẫu hiện hành QĐ 1986/2026 (EIR, Pre-BEP, BEP, RACI), bốn mẫu địa phương Quảng Ngãi và năm mẫu lịch sử QĐ 348/2021 (đã gắn nhãn bị thay thế). Summary diễn đạt lại từ nguồn; CC-BY-SA 4.0 áp dụng cho đóng góp gốc. Cần nội dung ISO có tính quy phạm thì mua từ iso.org.

## Dành cho ai

- BIM practitioner ở VN đang phải juggle ISO 19650 với quy định trong nước trong cùng một tài liệu.
- BIM Coordinator đang viết EIR / Pre-BEP / BEP theo bộ mẫu QĐ 1986/2026 (hoặc đối chiếu hồ sơ cũ theo QĐ 348/2021).
- Sinh viên + kỹ sư hay quên term nào nghĩa là gì (LOIN vs LOD, PIM vs AIM, federation vs aggregation, CDE states vs revision states).
- AI agent cần domain grounding cho BIM — các trang viết sao cho cả người đọc lẫn LLM đều parse được.

## Có gì bên trong

- **`summary_*.md`** — summary cấp chương của từng source document (mỗi ISO 19650 part, mỗi QĐ/Luật/NĐ/TT của VN).
- **Templates** — [`index.md#templates`](index.md#templates): mẫu đầy đủ có placeholder, bảng vận hành và tự kiểm. Chọn đúng địa bàn, phiên bản nguồn và tình trạng hiệu lực/thay thế.
- **Tracker pháp lý Việt Nam** — [`vn-bim-legal-watch.md`](vn-bim-legal-watch.md): nguồn phụ thuộc, thay thế và việc còn phải xác minh, đối chiếu 30/11/2026. Ngày kiểm lifecycle ISO giữ riêng ở tracker ISO.
- **Trang khái niệm** — `cde.md`, `eir.md`, `pim.md`, `loin.md`, `bep.md`, `lod-vn.md`, và ~13 trang nữa. Mỗi trang 1 topic, cross-link lẫn nhau.
- **Delta VN** — `lod-vn.md`, `bim-applicability-matrix-vn.md`, `bep-template-qd348-variants.md`: chỗ thực hành VN lệch với ISO, và lệch vì lý do gì.
- **`iso-19650.md`** — trang cha của series.
- **`index.md`** — catalog tổng.

## Đọc sao

Bắt đầu từ [`index.md`](index.md) cho catalog đầy đủ, hoặc nhảy thẳng vào 1 concept page nếu anh/chị đã biết mình cần gì.

### Tag nguồn

Mỗi trang đều có tag để anh/chị biết mệnh đề nào dựa trên bằng chứng gì:

- `[ISO-CORE:verified]` — đối chiếu với bản ISO gốc (mình giữ bản tham chiếu local; chỉ *nội dung factual* được diễn đạt lại, không phải wording).
- `[ISO-CORE:structure]` — theo cấu trúc clause của ISO nhưng chưa verbatim-verify.
- `[VN-BXD:verified]` — đối chiếu với PDF nguồn VN.
- `[VN-CP:verified]`, `[VN-QH:verified]`, `[VN-BQP:verified]`, `[VN-LOCAL:verified]` xác định cơ quan nguồn đã kiểm. `[VN-DRAFT:verified]` chỉ xác nhận đã đọc bản thảo, không xác nhận đã ban hành.
- `[COMMENTARY]` — tổng hợp / so sánh của bimwright.
- `[INFERRED]` — suy luận logic, không có source trực tiếp.

Nếu 1 statement quan trọng cho dự án, trace về tag nguồn trước khi dựa vào.

## License & attribution

Giấy phép **CC-BY-SA 4.0** — xem [`LICENSE`](LICENSE).

License phủ **đóng góp gốc** của bimwright: summary, paraphrase, chọn lọc, sắp xếp, commentary. License **không** cấp quyền lên standard gốc. Xem [`NOTICE.md`](NOTICE.md) cho policy per-source — source nào paraphrase theo fair-use / fair-dealing, source nào là văn bản nhà nước VN (công khai), source nào vẫn thuộc rights-holder gốc.

Nếu anh/chị cần normative text của ISO, mua từ iso.org. Wiki này không thay thế được.

## Contributing

Mở issue để đề xuất trang mới hoặc báo lỗi. Với pull request — xem [`NOTICE.md`](NOTICE.md). Quy tắc chính: **paraphrase, đừng paste.** Trích nguyên văn từ standard có bản quyền sẽ bị reject dù edit có thiện chí và nội dung đúng. Mô hình dual-tier chỉ work khi tier public giữ sạch.

---

## bimwright

Các công cụ mã nguồn mở kết nối trợ lý AI với ứng dụng BIM và CAD.

Tên **bimwright** ghép **BIM** với **wright**, một từ tiếng Anh cổ chỉ người thợ chế tạo hoặc xây dựng — như trong *shipwright* (thợ đóng tàu).

Thuộc nhóm dự án [bimwright](https://github.com/bimwright) —
[rvt-mcp](https://github.com/bimwright/rvt-mcp) · [dwg-mcp](https://github.com/bimwright/dwg-mcp) · [nwd-mcp](https://github.com/bimwright/nwd-mcp) · [ipt-mcp](https://github.com/bimwright/ipt-mcp) · bim-wiki (repo này).

---

<p align="center">
  Một dự án của <a href="https://github.com/bimwright">bimwright</a> —
  <a href="https://github.com/bimwright"><img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" height="24" align="middle" /></a>
</p>
