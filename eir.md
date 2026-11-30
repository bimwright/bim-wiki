---
title: "EIR — Exchange Information Requirements"
aliases: ["Exchange Information Requirements", "EIR", "Yêu cầu trao đổi thông tin"]
tags: ["#bim", "#iso-19650", "#concept", "#eir", "#information-requirements"]
type: concept
source: "[[summary_iso-19650-overview]]"
status: draft
created: 2026-04-18
updated: 2026-11-30
---

# EIR — Exchange Information Requirements

> **TL;DR:** EIR là tài liệu do Appointing Party lập, specify chính xác thông tin nào (LOIN, format, timing) cần nhận từ delivery team tại từng giai đoạn giao nộp.

## Khái niệm cốt lõi

- **Định nghĩa:** Yêu cầu thông tin được lập bởi hoặc thay mặt cho Appointing Party, định nghĩa thông tin cần được trao đổi trong quá trình delivery (ISO 19650-1, clause 3.3.6)
- **Vị trí trong hierarchy:** OIR → [AIR/PIR] → **EIR** → BEP (EIR là cầu nối giữa yêu cầu tổ chức và deliverables dự án)
- **Nội dung điển hình:**
  - [[loin]] cho từng information container / deliverable
  - Định dạng file và naming convention
  - CDE platform và workflow yêu cầu
  - Timeline giao nộp (coordination với MIDP/TIDP)
  - Tiêu chí acceptance (liên kết với "6 Cs" của Part 4)
- **Khi phát hành:** Được đính kèm trong tender documentation (Stage 2) — mỗi appointment có thể có EIR riêng trong dự án phức tạp
- **Delivery team dùng EIR để lập:** [[bep]] — BEP là response chính thức đối với EIR

## Áp dụng trong hồ sơ Việt Nam

`[COMMENTARY]` Với dự án Việt Nam, EIR nên ghi căn cứ xác định đối tượng BIM, phạm vi hợp đồng, thông tin cần nhận, định dạng và mốc thủ tục. Tra [[summary_nd-217-2026]] Điều 8 khoản 1–3 và [[summary_tt-34-2026]] để xác định phạm vi trước khi chọn mẫu. Danh mục hồ sơ ở [[summary_tt-39-2026]] được chuyển thành yêu cầu giao nộp, có người chịu trách nhiệm và tiêu chí chấp thuận; không thay danh mục đó bằng một yêu cầu chung “nộp mô hình”.

`[VN-BXD:verified]` Từ ngày **18/11/2026**, khung EIR tham khảo toàn quốc hiện hành là **[[summary_qd-1986]]** (Mục `2.3.3` & Phụ lục 03 *Yêu cầu thông tin trao đổi (EIR)* — [[template-eir-qd1986-2026]], thay thế [[summary_qd-348]]):
- **Cấu trúc mẫu EIR:** gồm **9 mục chính, 17 bảng** (`Bảng 1–15` phần thân + `Bảng 16–17` phân quyền CDE) và **7 biểu mẫu (`BM 01–07`)**.
- **Các nội dung bổ sung trọng tâm so với 2021:** `Bảng 2` (giai đoạn áp dụng và 6 hình thức triển khai `DBB, EC, EP, PC, EPC, chìa khóa trao tay` + phân định ranh giới bàn giao); `Bảng 7` (nội dung BIM theo 6 giai đoạn); `Bảng 8` (phân cấp yêu cầu thông tin **`OIR`, `PIR`, `AIR`**); `Bảng 10` (mô hình/dữ liệu đầu vào do chủ đầu tư bàn giao và thời hạn nhà thầu phản hồi); `Bảng 11` (7 mốc chuyển giao thông tin tối thiểu); và **Mục `4.6`** (5 yêu cầu dữ liệu BIM nộp cơ quan chuyên môn về xây dựng / đơn vị thẩm định).
- **Lấy ý kiến vận hành & chuẩn hóa kỹ thuật:** Mục `2.3.3` bổ sung phối hợp lấy ý kiến **Đơn vị quản lý vận hành** ngay từ giai đoạn chuẩn bị dự án để đưa thông tin phi hình học phục vụ AIM vào EIR; `Bảng 12` rút quy tắc đặt tên tệp về **7 trường + `…`** khớp `BM 05` và `TCVN 14177-2:2024` (bỏ trường `Công trình`, thêm `Cao trình/Vị trí/Lý trình`); `BM 03` dùng LOIN 5 giai đoạn × `LOD-G | LOD-I | DOC`; `BM 04` tách CDE DBB/Tích hợp (`W/W*/T/R/N`); `BM 06` Pre-BEP mở rộng lên **10 mục**; `BM 07` RACI tách Tích hợp (27 nhiệm vụ) & DBB (24 nhiệm vụ).
- **Bãi bỏ `Mẫu 4a`:** QĐ 1986 bãi bỏ hoàn toàn `Mẫu số 4a` đánh giá năng lực BIM của QĐ 348; đánh giá năng lực thực hiện theo Mục `2.3.2` & `Bảng 9` Hướng dẫn chung (không đưa tiêu chí BIM thành điều kiện tiên quyết loại bỏ nhà thầu ở gói thầu thi công thông thường).

## Quan hệ

- **Mẫu điền hiện hành (QĐ 1986/QĐ-BXD):** [[template-eir-qd1986-2026]] — đủ 9 mục, 17 bảng và `Biểu mẫu 01–07`; [[template-pre-bep-qd1986-2026]] là phản hồi sơ bộ (`BM 06`).
- **Mẫu lịch sử (đã thay thế) & địa phương:** [[template-eir-qd348-2021]] và [[template-pre-bep-qd348-2021]] thuộc QĐ 348/2021 (9 mục, 5 biểu mẫu; đã bị [[summary_qd-1986]] thay thế từ 18/11/2026, chỉ dùng tra hồ sơ cũ); [[template-eir-quang-ngai-2026]] thuộc Hướng dẫn Quảng Ngãi.

- **Parent:** [[information-requirements-hierarchy]]
- **Issued by:** [[bim-delivery-roles]] — Appointing Party phát hành EIR
- **Responded to by:** [[bep]] — Lead Appointed Party lập BEP đáp ứng EIR
- **Specifies:** [[loin]] — LOIN trong EIR xác định mức độ thông tin yêu cầu

## Nguồn

- [[summary_iso-19650-overview]]
- [[summary_iso-19650-1]] — Clause 5.5 `[ISO-CORE:verified/structure]` — 3 content categories: Technical (software, LOIN, formats) · Management (protocols, CDE) · Commercial (deliverables, milestones); lean principle: chỉ yêu cầu thông tin tối thiểu; EIR developed per appointment
- [[summary_iso-19650-2]] — Clauses 5.2.1 (Appointing party EIR), 5.4.3 (Lead appointed party EIR) `[ISO-CORE:verified]` — Thêm khái niệm EIR cascade xuyên suốt chuỗi cung ứng (supply chain)
- [[summary_iso-19650-3]] — Clause 5.2 (EIR cho vận hành) EIR được xây dựng từ AIR (thay vì PIR) cho mỗi lần phục vụ trigger event `[ISO-CORE:structure]`
- [[summary_iso-19650-4]] — Clause 7.6 `[ISO-CORE:structure]` — EIR đóng vai trò là thước đo đối chiếu (benchmark) cho mức độ Completeness của gói thông tin trao đổi
- [[summary_qd-1986]] — Mục `2.3.3` & Phụ lục 03 `[VN-BXD:verified]` — Ban hành mẫu EIR hiện hành (9 mục, 17 bảng, `BM 01–07`, bãi bỏ Mẫu 4a; thay QĐ 348 từ 18/11/2026)
- [[summary_qd-348]] — Phụ lục 02 *(lịch sử, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Mẫu EIR tham khảo năm 2021 (9 mục chính và 5 biểu mẫu vận hành; PDF tr.68–82)
- [[summary_bep-template-qd348]] *(lịch sử QĐ 348)* `[VN-BXD:verified]` — Mẫu BEP 2021 có trường tham chiếu EIR và liên kết trực tiếp giữa yêu cầu EIR với kế hoạch thực thi BIM
- [[summary_pre-bep-template-qd348]] *(lịch sử QĐ 348)* `[VN-BXD:verified]` — Mẫu 6a năm 2021 yêu cầu tham khảo EIR, chấp thuận hoặc đề xuất sửa mục tiêu, nội dung, chiến lược và mức độ chi tiết (PDF tr.89–90); không có trường điền riêng mang tên `Căn cứ EIR` trong mẫu gốc.
