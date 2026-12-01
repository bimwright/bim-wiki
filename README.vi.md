---
title: "bim-wiki"
updated: 2026-12-01
---

<p align="center">
  <img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" width="320" />
</p>

<h1 align="center">bim-wiki</h1>

<p align="center">
  Kho tri thức BIM song ngữ chọn lọc về ISO 19650 Parts 1-6 và khung pháp lý BIM Việt Nam (CC-BY-SA 4.0).
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-CC--BY--SA%204.0-blue.svg" alt="license" /></a>
  <a href="index.md"><img src="https://img.shields.io/badge/wiki-83%20pages-186BFF" alt="83 trang wiki" /></a>
  <a href="index.md#templates"><img src="https://img.shields.io/badge/templates-13%20fillable-6C47FF" alt="13 mẫu điền được" /></a>
</p>

<p align="center">
  <a href="README.md">English</a> | Tiếng Việt | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a>
</p>

## Tổng quan

`bim-wiki` là kho tri thức BIM công khai ưu tiên tiếng Việt, đối chiếu bộ tiêu chuẩn ISO 19650 Parts 1-6 với hệ thống văn bản BIM Việt Nam để kỹ sư, BIM Coordinator và AI agent tra cứu nhanh yêu cầu BEP, EIR, CDE, LOIN và LOD mà không mất dấu nguồn.

Bản đồ pháp lý bao phủ Luật 135/2025, NĐ 217/2026, NĐ 212/2026, TT 34/36/38/39 (2026) và QĐ 1986/QĐ-BXD (2026, thay thế QĐ 348/2021), cùng chế tài, hướng dẫn chuyên ngành và ba tỉnh. Các trang lịch sử vẫn được giữ và liên kết sang văn bản kế nhiệm.

| Hạng mục | Chi tiết |
|---|---|
| Phạm vi | ISO 19650 Parts 1-6 và khung pháp lý BIM Việt Nam |
| Quy mô | 83 trang wiki (gồm `index.md` và 13 mẫu Markdown điền được) |
| Bộ mẫu hiện hành | 4 mẫu QĐ 1986/2026 (EIR, Pre-BEP, BEP, RACI) và 4 mẫu địa phương Quảng Ngãi |
| Bộ mẫu lịch sử | 5 mẫu QĐ 348/2021 đã gắn nhãn bị thay thế, giữ để đối chiếu hồ sơ trước 18/11/2026 |
| Tracker pháp lý | [vn-bim-legal-watch.md](vn-bim-legal-watch.md), đối chiếu ngày 2026-11-30 |
| Đối tượng | Người làm BIM tại Việt Nam, BIM Coordinator, sinh viên và AI agent |
| Giấy phép | CC-BY-SA 4.0 cho phần đóng góp gốc, tóm tắt và mẫu biểu ([NOTICE.md](NOTICE.md)) |

## Nội dung kho tri thức

Toàn bộ 83 trang wiki là tệp Markdown phẳng ở thư mục gốc (không tính bốn tệp `README*.md` và `NOTICE.md`):

| Nhóm trang | Số lượng | Ví dụ và phạm vi |
|---|---:|---|
| Tóm tắt nguồn (`summary_*.md`) | 42 | Tóm tắt cấp chương ISO 19650 Parts 1-6, Luật, NĐ, TT, QĐ, hướng dẫn chuyên ngành và 3 tỉnh |
| Mẫu điền được (`template-*.md`) | 13 | Mẫu EIR, Pre-BEP, BEP, RACI, đăng ký CDE và nghiệm thu kèm placeholder và tự kiểm |
| Trang khái niệm | 19 | Mỗi chủ đề một trang (`cde.md`, `eir.md`, `bep.md`, `pim.md`, `aim.md`, `loin.md`, `lod-vn.md`, `midp-tidp.md`, `federation.md`) |
| Đối chiếu và delta VN | 3 | `pas-1192-mapping.md`, `bep-template-qd348-variants.md`, `pre-bep-template-qd348-variants.md` |
| Tracker và tổng hợp | 4 | `vn-bim-legal-watch.md`, `iso-19650-revision-watch.md`, `vn-bim-landscape.md`, `bim-applicability-matrix-vn.md` |
| Mục lục và trang bộ tiêu chuẩn | 2 | `index.md` (catalog tổng) và `iso-19650.md` (trang cha bộ ISO 19650) |

## Bắt đầu nhanh

- **Tra cứu toàn bộ catalog:** mở [index.md](index.md) để xem đủ 83 trang theo nhóm thực thể, khái niệm, đối chiếu, tracker, tóm tắt, mẫu biểu và tổng hợp.
- **Kiểm tra nghĩa vụ áp dụng BIM tại Việt Nam:** bắt đầu từ [bim-applicability-matrix-vn.md](bim-applicability-matrix-vn.md), sau đó kiểm tra phiên bản nguồn và chuỗi thay thế tại [vn-bim-legal-watch.md](vn-bim-legal-watch.md).
- **Soạn EIR, Pre-BEP, BEP hoặc RACI:** chọn mẫu tại [index.md#templates](index.md#templates). Dùng bộ QĐ 1986/2026 cho dự án hiện hành, bộ Quảng Ngãi cho đúng phạm vi địa phương và chỉ dùng QĐ 348/2021 khi đối chiếu hồ sơ lịch sử trước 18/11/2026.
- **Nạp ngữ cảnh cho AI agent:** đọc [index.md](index.md) trước, rồi đi theo liên kết phẳng `[[slug]]` tới đúng trang tóm tắt hoặc khái niệm.

## Quy ước trích dẫn nguồn

Mỗi trang đều gắn nhãn nguồn để người đọc kiểm chứng căn cứ trước khi áp dụng vào hợp đồng hoặc hồ sơ dự án:

- `[ISO-CORE:verified]` - đã đối chiếu với văn bản ISO gốc (chỉ diễn đạt lại nội dung thực tế, không sao chép nguyên văn).
- `[ISO-CORE:structure]` - bám cấu trúc điều khoản ISO nhưng chưa đối chiếu nguyên văn.
- `[VN-BXD:verified]` - đã đối chiếu với bản PDF nguồn của Bộ Xây dựng.
- `[VN-CP:verified]`, `[VN-QH:verified]`, `[VN-BQP:verified]`, `[VN-LOCAL:verified]` - xác định cơ quan ban hành đã kiểm (Chính phủ, Quốc hội, Bộ Quốc phòng, địa phương).
- `[VN-DRAFT:verified]` - xác nhận đã đọc bản dự thảo lấy ý kiến, không phải văn bản đã ban hành.
- `[COMMENTARY]` - tổng hợp, so sánh hoặc ghi chú vận hành của bimwright.
- `[INFERRED]` - suy luận logic không nêu trực tiếp trong một nguồn đơn lẻ.

## Điểm vào chính

| Trang vào | Mục đích |
|---|---|
| [index.md](index.md) | Catalog tổng của toàn bộ 83 trang wiki |
| [vn-bim-legal-watch.md](vn-bim-legal-watch.md) | Tracker pháp lý BIM Việt Nam, chuỗi thay thế và điểm cần xác minh tiếp (đối chiếu 2026-11-30) |
| [vn-bim-landscape.md](vn-bim-landscape.md) | Bản đồ văn bản trung ương, chuyên ngành, địa phương và dự thảo BIM Việt Nam |
| [bim-applicability-matrix-vn.md](bim-applicability-matrix-vn.md) | Tra nghĩa vụ, ngoại lệ, chuyển tiếp, CDE, chi phí và dữ liệu dự án tại Việt Nam |
| [summary_qd-1986.md](summary_qd-1986.md) | Tóm tắt QĐ 1986/QĐ-BXD (18/11/2026), Hướng dẫn chung BIM hiện hành thay thế QĐ 348/2021 |
| [iso-19650.md](iso-19650.md) | Trang cha bộ ISO 19650 Parts 1-6 và liên kết tracker phiên bản |
| [index.md#templates](index.md#templates) | Danh mục 13 mẫu Markdown điền được (QĐ 1986/2026, Quảng Ngãi 2026, lịch sử QĐ 348/2021) |
| [cde.md](cde.md), [eir.md](eir.md), [bep.md](bep.md), [loin.md](loin.md) | Các trang khái niệm cốt lõi ISO 19650 nối với thực hành Việt Nam |
| [NOTICE.md](NOTICE.md) | Chính sách bản quyền theo nguồn, quy tắc diễn đạt lại và phạm vi giấy phép |

## Đóng góp

Mở issue để đề xuất trang mới, cập nhật thay đổi pháp lý hoặc báo lỗi. Trước khi gửi pull request, hãy đọc [NOTICE.md](NOTICE.md).

Quy tắc cốt lõi: **diễn đạt lại, không sao chép dán.** Các đoạn trích nguyên văn từ tiêu chuẩn có bản quyền (như ISO 19650) sẽ bị từ chối kể cả khi nội dung chính xác. Hãy trích dẫn điều khoản và viết lại bằng lời của bạn.

## Hệ sinh thái bimwright

| Repository | Phạm vi | Giấy phép |
|---|---|---|
| [rvt-mcp](https://github.com/bimwright/rvt-mcp) | Cổng MCP cho Autodesk Revit 2022-2027 | Apache-2.0 |
| [dwg-mcp](https://github.com/bimwright/dwg-mcp) | Cổng MCP cho Autodesk AutoCAD 2022-2027 | Apache-2.0 |
| [nwd-mcp](https://github.com/bimwright/nwd-mcp) | Cổng MCP cho Autodesk Navisworks Manage 2022-2027 | Apache-2.0 |
| [ipt-mcp](https://github.com/bimwright/ipt-mcp) | Cổng MCP cho Autodesk Inventor 2022-2027 | Apache-2.0 |
| [bim-wiki](https://github.com/bimwright/bim-wiki) | Kho tri thức BIM song ngữ (ISO 19650 và pháp lý BIM Việt Nam) | CC-BY-SA 4.0 |

## Giấy phép

Phần đóng góp gốc của bimwright (tóm tắt, diễn đạt lại, chọn lọc, sắp xếp, mẫu biểu và bình luận) được phát hành theo giấy phép **CC-BY-SA 4.0**. Xem [LICENSE](LICENSE).

Giấy phép này không cấp quyền sử dụng đối với các tiêu chuẩn gốc có bản quyền. Xem [NOTICE.md](NOTICE.md) để biết chính sách theo từng nguồn. Nếu cần văn bản ISO có tính quy phạm, vui lòng mua bản chính thức tại [iso.org](https://www.iso.org/).
