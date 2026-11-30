---
title: "BEP — BIM Execution Plan"
aliases: ["BIM Execution Plan", "BEP", "Kế hoạch thực hiện BIM"]
tags: ["#bim", "#iso-19650", "#concept", "#bep"]
type: concept
source: "[[summary_iso-19650-overview]]"
status: draft
created: 2026-04-18
updated: 2026-11-30
---

# BEP — BIM Execution Plan

> **TL;DR:** BEP là tài liệu do delivery team lập, mô tả cách họ sẽ đáp ứng yêu cầu thông tin của Appointing Party; có hai phiên bản (pre-appointment và post-appointment).

## Khái niệm cốt lõi

- **Định nghĩa:** Tài liệu chi tiết hóa cách delivery team (lead appointed party) sẽ thực hiện quản lý thông tin, đáp ứng [[eir]] và [[information-requirements-hierarchy]] cho dự án (ISO 19650-2)
- **Hai phiên bản:**
  - **Pre-appointment BEP (Stage 3):** Lập trong giai đoạn tender response — chứa assessment về năng lực, phương pháp, kế hoạch tổng thể
  - **Post-appointment / Confirmed BEP (Stage 4):** Ký kết sau khi được chỉ định — chi tiết hóa với TIDP, MIDP, responsibility matrix cụ thể
- **Nội dung điển hình:**
  - Project standards và naming conventions
  - Software, hardware, CDE platform được sử dụng
  - [[loin]] cho từng deliverable
  - Roles & responsibilities (xem [[bim-delivery-roles]])
  - MIDP (Master Information Delivery Plan) và TIDPs
  - Quality control procedures
- **Bối cảnh Việt Nam:** [[summary_qd-1986]] (hiệu lực 18/11/2026, thay QĐ 348) ban hành mẫu **Pre-BEP** tại Phụ lục 03 `Biểu mẫu 06` (**10 mục**, thay cho Mẫu 6a 7 mục năm 2021) và mẫu **BEP** chính thức tại Phụ lục 04 (**7 mục chính, 14 bảng, 9 biểu mẫu `BM 01–09`**).

## Áp dụng trong hồ sơ Việt Nam

`[COMMENTARY]` BEP phản hồi từng yêu cầu của EIR và chỉ rõ cách kiểm tra kết quả: mô hình nào, người lập/kiểm/duyệt, định dạng, mốc giao, CDE và phiên bản. Hồ sơ Việt Nam cần nối kế hoạch này với [[summary_nd-217-2026]], [[summary_tt-39-2026]] và [[midp-tidp]]. Ngưỡng nghĩa vụ, chuyển tiếp và chi phí được tra ở các summary; mẫu BEP không tự quyết định các nội dung pháp lý đó.

`[VN-BXD:verified]` Khung Pre-BEP và BEP tham khảo hiện hành theo **[[summary_qd-1986]]**:
- **Pre-BEP ([[template-pre-bep-qd1986-2026]] — Phụ lục 03 `BM 06`):** mở rộng từ 7 lên **10 mục**, đổi mục 4 thành *Mức độ nhu cầu thông tin (LOIN)*, bỏ giới hạn giai đoạn nghiên cứu khả thi (FS) ở mục 6, và bổ sung 3 mục mới: **mục 8** (Phạm vi theo giai đoạn và hình thức triển khai dự án), **mục 9** (Quản lý nhà thầu phụ và nhà cung cấp), **mục 10** (An toàn thông tin).
- **BEP ([[template-bep-qd1986-2026]] — Phụ lục 04):** gồm **7 mục chính, 14 bảng** (`Bảng 1–12` phần thân + `Bảng 13–14` phân quyền CDE) và **9 biểu mẫu (`BM 01–09`)**:
  - **Phân định trách nhiệm lập BEP (Mục `2.2` & `Bảng 3`):** với **hình thức tích hợp** (`EC, EP, PC, EPC, chìa khóa trao tay`), **tổng thầu/nhà thầu chính** lập BEP tổng thể (chỉ định BIM Manager đầu mối, chịu trách nhiệm tuân thủ BEP cho cả chuỗi cung ứng nhà thầu phụ, nhà cung cấp); với **DBB**, từng nhà thầu lập BEP cho phạm vi gói thầu của mình và thống nhất với Tư vấn BIM/chủ đầu tư.
  - **Bổ sung phần thân BEP:** Mục `5.2` / `Bảng 9` (kết quả rà soát mô hình đầu vào nối với `Bảng 10` EIR); Mục `5.4` (quy trình tổng hợp TIDP → MIDP với 5 mốc tối thiểu); Mục `5.5` (dữ liệu BIM nộp cơ quan chuyên môn về xây dựng / đơn vị thẩm định); Mục `7.6` (Hệ thống phân loại); quy tắc đơn vị cho dự án hỗn hợp và tham số trắc địa VN-2000 cho tuyến; Mục `7.10` bỏ điều khoản cũ lấy mô hình tổng hợp khi có mâu thuẫn để sửa thành rà soát, thống nhất và cập nhật khớp giữa mô hình với hồ sơ pháp lý.
  - **Các biểu mẫu nổi bật (`BM 01–09`):** bổ sung mới hoàn toàn **`BM 05 TIDP`** (7 cột cho từng nhà thầu/nhà cung cấp); **`BM 01`** RACI tách 2 bảng (Tích hợp 27 nhiệm vụ / DBB 24 nhiệm vụ); **`BM 03`** LOIN 5 giai đoạn × `LOD-G | LOD-I | DOC`; **`BM 04`** MIDP mở rộng 4 bảng mã (`16` Khối tích/Hệ thống, `10` Cao trình/Vị trí/Lý trình, `23` Loại/Kiểu, `18` Vai trò); **`BM 06`** CDE (`W/W*/T/R/N`); **`BM 08`** lịch họp mở rộng lên 8 loại; **`BM 09`** kiểm tra mô hình mở rộng từ 3 lên **7 loại kiểm tra QA/QC** (bổ sung kiểm tra đầy đủ theo LOIN, đối chiếu khối lượng BOQ, trao đổi định dạng IFC, toàn vẹn dữ liệu).

## Quan hệ

- **Mẫu điền hiện hành (QĐ 1986/QĐ-BXD):** [[template-pre-bep-qd1986-2026]] (`BM 06` EIR, 10 mục), [[template-bep-qd1986-2026]] (PL 04, 7 mục và `BM 01–09`); đầu vào [[template-eir-qd1986-2026]].
- **Mẫu lịch sử (đã thay thế) & địa phương:** [[template-pre-bep-qd348-2021]], [[template-bep-qd348-2021]], [[template-eir-qd348-2021]] và [[template-nang-luc-bim-qd348-2021]] (`Mẫu 4a` đã bị bãi bỏ trong QĐ 1986) thuộc QĐ 348/2021 (chỉ dùng tra hồ sơ trước 18/11/2026); [[template-bep-quang-ngai-2026]] là đề cương địa phương; [[summary_du-thao-huong-dan-bim-2026]] là bản dự thảo 2026-09 trước ban hành.

- **Parent:** [[bim]]
- **Responds to:** [[eir]] — BEP là response của delivery team đối với EIR
- **Contains:** MIDP (Master Information Delivery Plan), TIDPs (Task Information Delivery Plans)
- **Involves:** [[bim-delivery-roles]] — Lead Appointed Party chịu trách nhiệm lập BEP

## Nguồn

- [[summary_iso-19650-overview]]
- [[summary_iso-19650-2]] — Clauses 5.3.2 (Pre-appointment), 5.4.1 (Post-appointment/confirmed) `[ISO-CORE:verified]` — cập nhật definition và quy định BEP là living document
- [[summary_qd-1986]] — Mục `2.3.4`, `2.4`, Phụ lục 03 `BM 06` & Phụ lục 04 `[VN-BXD:verified]` — Ban hành mẫu Pre-BEP (10 mục) và BEP hiện hành (7 mục, 14 bảng, `BM 01–09` gồm `BM 05 TIDP` và `BM 09` 7 loại kiểm tra QA/QC; thay QĐ 348 từ 18/11/2026)
- [[summary_qd-348]] — Phụ lục 03 & Phụ lục 02 Mẫu 6a *(lịch sử, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Mẫu BEP 2021 kèm 8 biểu mẫu vận hành (PDF tr.95–116) và Mẫu 6a (tr.89–90)
- [[summary_bep-template-qd348]] *(lịch sử QĐ 348)* `[VN-BXD:verified]` — Mô tả khung BEP vận hành năm 2021 (biểu mẫu 01–08)
- [[summary_pre-bep-template-qd348]] *(lịch sử QĐ 348)* `[VN-BXD:verified]` — Mô tả Mẫu Pre-BEP rút gọn năm 2021, gồm 7 mục chính theo Mẫu 6a, PDF tr.89–90
