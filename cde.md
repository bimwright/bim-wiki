---
title: "CDE — Common Data Environment"
aliases: ["Common Data Environment", "CDE", "Môi trường dữ liệu chung"]
tags: ["#bim", "#iso-19650", "#concept", "#cde"]
type: concept
source: "[[summary_iso-19650-overview]]"
status: draft
created: 2026-04-18
updated: 2026-11-30
---

# CDE — Common Data Environment

> **TL;DR:** Môi trường dữ liệu chung (CDE) là hệ thống quản lý và chia sẻ thông tin của dự án BIM, với workflow 4 trạng thái: WIP → Shared → Published → Archive.

## Khái niệm cốt lõi

- **Định nghĩa:** Nguồn thông tin duy nhất (single source of truth) được thỏa thuận để thu thập, quản lý và phổ biến mọi tài liệu, mô hình thông tin cho toàn dự án/tài sản (ISO 19650-1, clause 3.3.15)
- **4 trạng thái CDE workflow:**
  1. **WIP (Work In Progress):** Thông tin đang được tạo/chỉnh sửa — chỉ tác giả truy cập
  2. **Shared:** Thông tin đã chia sẻ để review/tham chiếu bởi delivery team
  3. **Published:** Thông tin được phê duyệt chính thức — Appointing Party truy cập
  4. **Archive:** Thông tin đã kết thúc vòng đời hoạt động — lưu trữ tham chiếu
- **Vai trò trong ISO 19650:** CDE là xương sống của mọi trao đổi thông tin — mọi state transition (WIP→Shared→Published) đều phải đi qua CDE với tiêu chí "6 Cs" (Part 4)
- **Không bắt buộc là 1 phần mềm cụ thể:** CDE là *concept* — có thể triển khai bằng nhiều platform khác nhau

## Chi tiết / Triển khai

- **State transition criteria (Part 4):** Mỗi transition có tiêu chí kiểm tra: Conformance, Continuity, Communication, Consistency, Completeness, và CDE status codes đúng
- **Security overlay (Part 5):** CDE phải tuân thủ security management plan — thông tin nhạy cảm cần kiểm soát truy cập bổ sung
- **H&S integration (Part 6):** Risk register và H&S data được share qua CDE theo 5-step cycle

## Áp dụng trong hồ sơ Việt Nam

`[COMMENTARY]` Khi lập hồ sơ Việt Nam, phân biệt **CDE dự án**, hồ sơ phát hành cho cơ quan nhà nước và **CSDL quốc gia**. Tra điều kiện CDE, quyền/bảo mật ở [[summary_nd-217-2026]] Điều 8 khoản 4, 6; ranh giới dữ liệu ở [[summary_nd-212-2026]] và hồ sơ/thời điểm cập nhật ở [[summary_tt-39-2026]]. Trong EIR/BEP, xác định người quản trị, quyền đọc/ghi, người duyệt, phiên bản phát hành, lưu trữ và bằng chứng giao nhận; không coi mọi dữ liệu WIP là dữ liệu phải công khai.

`[VN-BXD:verified]` Hướng dẫn chung hiện hành **[[summary_qd-1986]]** (thay [[summary_qd-348]] từ 18/11/2026) chuyển toàn bộ CDE lên đầu Phần 2 (**Mục `2.2`**, PDF tr. 38–45, trước bước lập HSMT/BEP) và cập nhật đồng bộ trong `BM 04 EIR / BM 06 BEP`:
- **Chuẩn viện dẫn & thuật ngữ:** viện dẫn **`TCVN 14177-1:2024`** (và `TCVN 14177-2:2024` cho đặt tên), đổi thuật ngữ *"vùng chứa thông tin"* thành **`công-te-nơ thông tin`**, bỏ danh sách nhà cung cấp phần mềm CDE thương mại (`3.2.6` QĐ 348).
- **Thiết lập & công trình đặc thù:** khi giao nhà thầu/tổng thầu thiết lập hạ tầng CDE cần thỏa thuận rõ trong hợp đồng về quyền quản lý tổng thể và bàn giao đầy đủ dữ liệu gốc, cấu trúc thư mục, nhật ký truy vết khi kết thúc gói thầu (`2.2.2 a`); với công trình đặc thù an ninh, quốc phòng, bí mật nhà nước, chủ đầu tư cân nhắc mô hình hạ tầng CDE bảo đảm an toàn thông tin (`1.2` Bước 3).
- **Phân quyền 5 ký hiệu & tách 2 ma trận (`BM 04 EIR / BM 06 BEP`):** thay bộ `W/R/N` cũ bằng **5 ký hiệu `W / W* / T / R / N`** — thêm **`W*`** (*chỉ ghi trong WIP của đơn vị mình, không xem WIP đơn vị khác*) và **`T`** (*phê duyệt chuyển trạng thái giữa các khu vực, không sửa nội dung*) — và tách riêng **ma trận DBB (7 cột chủ thể)** với **ma trận Hình thức Tích hợp (8 cột chủ thể)** kèm mô tả **luồng chuyển trạng thái** (bổ sung quy trình xử lý sai sót ở cả `Chia sẻ` và `Phát hành` tại `2.2.3`; không còn cho phép tư vấn/nhà thầu ghi `W` ở `Shared` hay chủ đầu tư đọc `R` trong `WIP` của nhà thầu).
- **Siêu dữ liệu & mã phiên bản (`Bảng 8` Hướng dẫn / `Bảng 13` EIR):** đổi cột `Hiệu chỉnh` → **`Mã phiên bản`**, `Dữ liệu phi hình học` → **`Dữ liệu thông tin, thuộc tính`**; dùng nhãn `Chia sẻ (Không chính thức)` / `PHÁT HÀNH TÀI LIỆU (chính thức)` và **bỏ chữ *"pháp lý"* ở trạng thái `S4`**; sửa mã phiên bản trạng thái tạm chấp thuận `B1, Bn…` về **`P01 đến P0n`** (phù hợp tiền tố `A/B` cho `C/P`).
- **An toàn thông tin, bảo mật (`2.2.5`):** 5 nhóm biện pháp (truy cập, sao lưu, hạ tầng/truyền dẫn, quét mã độc, nhật ký) được nêu ở mức **khuyến nghị, tham khảo**, gắn yêu cầu tuân thủ pháp luật bí mật nhà nước, an toàn thông tin, lưu trữ và sở hữu trí tuệ.

## Quan hệ

- **Bảng áp dụng hiện hành (QĐ 1986/QĐ-BXD):** `Biểu mẫu 04` của [[template-eir-qd1986-2026]] (`Bảng 16–17`) và `Biểu mẫu 06` của [[template-bep-qd1986-2026]] (`Bảng 13–14`) — dùng 5 ký hiệu `W/W*/T/R/N`, tách riêng bảng DBB (7 cột) và Tích hợp (8 cột) kèm luồng chuyển trạng thái.
- **Bảng lịch sử (đã thay thế):** `Biểu mẫu 04` của [[template-eir-qd348-2021]] và `Biểu mẫu 05` của [[template-bep-qd348-2021]] thuộc QĐ 348/2021 (1 bảng `W/R/N`, chỉ dùng đối chiếu hồ sơ trước 18/11/2026).
- **Địa phương:** [[summary_bim-quang-ngai-2026]] và [[template-dang-ky-cde-quang-ngai-2026]] thuộc hệ thống Sở Quảng Ngãi; không dùng phiếu đó làm thủ tục bắt buộc tại [[summary_bim-dak-lak-2026]] hoặc địa bàn khác.

- **Parent:** [[iso-19650]]
- **Used by:** [[pim]], [[aim]] — cả hai đều được quản lý trong CDE
- **Related:** [[bim-delivery-roles]] — Appointing Party nhận thông tin từ Published state; [[eir]] — Exchange Information Requirements định nghĩa cái gì được publish lên CDE

## Nguồn

- [[summary_iso-19650-overview]]
- [[summary_iso-19650-1]] — Clause 12 `[ISO-CORE:verified/structure]` — cụ thể hóa **CDE Solution** (technology platform) vs **CDE Workflow** (organizational process); Clause 3.3.15 definition verified; status code scheme reference sang [[uk-national-annex]]
- [[summary_iso-19650-2]] — Clauses 5.1.7 (establish CDE workflow) và 5.6, 5.7 (State mapping) `[ISO-CORE:verified]`
- [[summary_iso-19650-3]] — Clause 5.1.9 và 5.1.10 (tích hợp enterprise systems CAFM/CMMS vào CDE) `[ISO-CORE:structure]` — CDE phục vụ như lõi Published chứa AIM liên tục, phải giao tiếp với hệ thống doanh nghiệp
- [[summary_iso-19650-4]] — Định nghĩa quá trình thay đổi trạng thái trong CDE phải đi qua 2 mốc Decision A & Decision B (Clause 6), thông qua sự giám định của 6 tiêu chuẩn 6 Cs (Clause 7) `[ISO-CORE:structure]`
- [[summary_qd-1986]] — Mục `2.2` (`Hình 6`, `Bảng 8`), `Biểu mẫu 04 EIR` (`Bảng 16–17`) & `Biểu mẫu 06 BEP` (`Bảng 13–14`) `[VN-BXD:verified]` — Viện dẫn `TCVN 14177-1:2024`, chuẩn hóa phân quyền `W/W*/T/R/N` tách DBB/Tích hợp, `Mã phiên bản` `P01..P0n` cho `B1`, bỏ chữ *"pháp lý"* ở `S4`, và `2.2.5` bảo mật khuyến nghị (thay QĐ 348 từ 18/11/2026)
- [[summary_qd-348]] — Khoản 3.2 *(lịch sử, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Workflow 4 vùng CDE năm 2021 kèm mã trạng thái `S0–S4, A1–An, B1–Bn`
- [[summary_revit-handover]] — Thực địa hóa CDE vào môi trường thao tác phần mềm: Gate 1 (WIP → Shared) Audit & rọn rác nội bộ; Gate 2 (Shared → Published) xử lý Sheet Sets, Design options để bảo vệ legal form.
- [[summary_bep-template-qd348]] *(lịch sử QĐ 348, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Biểu mẫu 05 năm 2021 quy định ma trận phân quyền CDE
- [[summary_pre-bep-template-qd348]] *(lịch sử QĐ 348, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Mẫu Pre-BEP năm 2021 có mục quản lý thông tin/CDE
