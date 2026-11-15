---
title: "EIR — Exchange Information Requirements"
aliases: ["Exchange Information Requirements", "EIR", "Yêu cầu trao đổi thông tin"]
tags: ["#bim", "#iso-19650", "#concept", "#eir", "#information-requirements"]
type: concept
source: "[[summary_iso-19650-overview]]"
status: draft
created: 2026-04-18
updated: 2026-11-15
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

## Quan hệ

- **Mẫu điền theo nguồn 2021:** [[template-eir-qd348-2021]] — đủ 9 mục và 5 biểu mẫu vận hành; [[template-pre-bep-qd348-2021]] là phản hồi sơ bộ.
- **Theo địa bàn/phiên bản:** [[template-eir-quang-ngai-2026]] thuộc Hướng dẫn Quảng Ngãi; [[template-eir-du-thao-huong-dan-2026]] là **DỰ THẢO tháng 9/2026**, không phải mẫu Bộ đã ban hành.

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
- [[summary_qd-348]] — Phụ lục 02 `[VN-BXD:verified]` — Cung cấp mẫu EIR tham khảo (9 mục chính và 5 biểu mẫu vận hành; PDF tr.68–82)
- [[summary_bep-template-qd348]] `[VN-BXD:verified]` — Mẫu BEP có trường tham chiếu EIR và liên kết trực tiếp giữa yêu cầu EIR với kế hoạch thực thi BIM
- [[summary_pre-bep-template-qd348]] `[VN-BXD:verified]` — Mẫu 6a yêu cầu tham khảo EIR, chấp thuận hoặc đề xuất sửa mục tiêu, nội dung, chiến lược và mức độ chi tiết (PDF tr.89–90); không có trường điền riêng mang tên `Căn cứ EIR` trong mẫu gốc.
