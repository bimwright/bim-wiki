---
title: "LOIN — Level of Information Need"
aliases: ["Level of Information Need", "LOIN", "Level of Detail", "LOD", "Level of Development", "Mức độ nhu cầu thông tin"]
tags: ["#bim", "#iso-19650", "#concept", "#loin"]
type: concept
source: "[[summary_iso-19650-overview]]"
status: draft
created: 2026-04-18
updated: 2026-11-30
---

# LOIN — Level of Information Need

> **TL;DR:** LOIN xác định thông tin cần thiết cho một mục đích, đối tượng và mốc giao nộp; không thể thay bằng một số LOD duy nhất.

`[COMMENTARY]` Các từ khóa LOD trong aliases được giữ để tra cứu từ trang cũ; chúng không có nghĩa LOD và LOIN là thuật ngữ đồng nghĩa.

## Khái niệm cốt lõi

- **Định nghĩa:** Mức độ thông tin cần thiết để phục vụ một mục đích cụ thể (ISO 19650-1, clause 3.3.16); được xác định bởi Appointing Party trong [[eir]]
- **Khác với LOD:** LOD (Level of Detail/Development) là khái niệm thực hành phổ biến (AIA, BIMForum) nhưng không phải thuật ngữ ISO. LOIN là chuẩn hóa quốc tế — dùng "need" (nhu cầu) thay "detail" (chi tiết) để nhấn mạnh mục đích sử dụng thúc đẩy yêu cầu thông tin
- **Ba loại thông tin trong LOIN (EN 17412-1):**
  - **Geometrical information:** Mức chi tiết, số chiều, vị trí, hình thức hiển thị và hành vi tham số
  - **Alphanumerical information:** Thuộc tính, tham số, phân loại, tài liệu
  - **Documentation:** Văn bản, bản vẽ 2D, bảng biểu
- **Thời điểm xác định:** Được specify trong [[eir]] trước khi tender — delivery team phải đáp ứng LOIN này trong [[bep]]

## Chi tiết / Triển khai

- **Cách dùng thực tế:** Appointing Party điền LOIN vào EIR theo từng information container (Revit model, clash report, COBie data...) cho từng giai đoạn delivery
- **Phương pháp liên quan:** EN 17412-1:2020 là tài liệu về phương pháp xác định nhu cầu thông tin; không gán một tài liệu năm 2020 thành viện dẫn của bản ISO 19650-1:2018. Phạm vi đợt tích hợp này tập trung vào nguồn hướng dẫn và dòng dự thảo Việt Nam đã đọc.

## Áp dụng trong hồ sơ Việt Nam

`[COMMENTARY]` Khi quy định nhu cầu thông tin trong EIR, mô tả mục đích, mốc giao, người nhận, đối tượng và ba nhóm nội dung cần kiểm tra. Một nhãn LOD đơn lẻ không xác định đủ các yêu cầu này. Các mức hình học chuyên ngành ở [[summary_tt-101-2026-bqp]] cần giữ đúng phạm vi; không áp chúng như thang LOIN chung.

`[VN-BXD:verified]` Từ ngày **18/11/2026**, hướng dẫn chung **[[summary_qd-1986]]** (thay thế [[summary_qd-348]]) chính thức viện dẫn **`ISO 7817-1:2024`** cùng `BIMForum LOD 2025 Part I` và đưa **LOIN** vào thực hành Việt Nam tại **Mục `3.3.7`** (PDF tr. 56–64) và **`Biểu mẫu 03`** của cả EIR lẫn BEP:
- **Ba thành phần LOIN:** **`LOD-G`** (mức độ chi tiết hình học — giữ 5 mức tham chiếu `100, 200, 300, 350, 400` tại `Bảng 11`, không có LOD 500), **`LOD-I`** (mức độ thông tin — **bỏ hoàn toàn thang số 100–400**, xác định phi số học qua **4 câu hỏi**: *Mục đích — Thời điểm — Chủ thể — Đối tượng* tại `Bảng 12` và gắn trực tiếp với `EIR, PIR, AIR`), và **`DOC`** (tài liệu đính kèm — 6 loại tại `Bảng 13`).
- **`Biểu mẫu 03` (EIR & BEP):** tách thành **2 bảng nối tiếp phủ 5 giai đoạn** (*Thiết kế giai đoạn chuẩn bị đầu tư; Thiết kế xây dựng triển khai sau khi dự án được phê duyệt; Mua sắm; Thi công và lắp đặt; Chạy thử, hoàn công, bàn giao vận hành*), mỗi giai đoạn gồm đủ **3 cột `LOD-G | LOD-I | DOC`**. Chỉ `LOD-G` điền số `100–400`; `LOD-I` và `DOC` đặt dấu `*` để liệt kê cụ thể theo cấu kiện (gồm thông tin thiết bị nhà cung cấp ở giai đoạn Mua sắm và dữ liệu lập AIM ở giai đoạn Hoàn công).
- Đối với phần chi tiết cấu kiện theo khung LOD năm 2021 (QĐ 347), xem [[lod-vn]].

## Quan hệ

- **Hướng dẫn chung Việt Nam đã ban hành:** [[summary_qd-1986]] (Mục `3.3.7`, `Biểu mẫu 03` EIR/BEP) — chính thức áp dụng LOIN với 3 thành phần `LOD-G | LOD-I | DOC` trên 2 bảng × 5 giai đoạn, viện dẫn `ISO 7817-1:2024`; bản dự thảo tháng 09/2026 trước khi ký là [[summary_du-thao-huong-dan-bim-2026]] (đã hoàn tất thành QĐ 1986).
- **Dòng dự thảo TCVN độc lập:** [[summary_du-thao-tcvn-loin-2026]] phân biệt bản tháng 8, bản trắng tháng 10 (tham khảo `ISO 7817-1:2024`) và giải trình — vẫn theo dõi riêng ở trạng thái **DỰ THẢO** theo quan sát 15/11/2026 (chưa tuyên bố là TCVN đã công bố). Không cộng các số `LOD-G` để tính LOIN.

- **Parent:** [[bim]]
- **Defined in:** [[eir]] — Exchange Information Requirements chứa LOIN cho từng exchange
- **Related:** [[information-requirements-hierarchy]] — LOIN là output của EIR, được khai báo trong PIR/AIR
- **Đối chiếu:** [[lod-vn]] — khung LOD 2021 (QĐ 347) và bước chuyển tiếp sang LOIN trong QĐ 1986 (2026).

## Nguồn

- [[summary_iso-19650-overview]]
- [[summary_iso-19650-1]] — Clause 11.2 `[ISO-CORE:verified/structure]` — xác nhận definition (3.3.16 verified); 4 components: Purpose (WHY) · Content (WHAT: geometrical + alphanumerical + documentation) · Form (HOW presented) · Format (technical format for exchange); LOIN identified per [[information-container]] và recorded trong TIDPs
- [[summary_qd-1986]] — Mục `3` (viện dẫn `ISO 7817-1:2024`), Mục `3.3.7` (`Bảng 11–14`) & `Biểu mẫu 03` EIR/BEP `[VN-BXD:verified]` — Đưa LOIN (`LOD-G 100–400`, `LOD-I` phi số học theo 4 câu hỏi, `DOC`) vào hướng dẫn chung Việt Nam từ 18/11/2026
- [[summary_qd-347]] — `[VN-BXD:verified]` — Quyết định số 347/QĐ-BXD (2021) của Việt Nam dùng bảng mapping LOD (Level of Development) của BIMForum 2019 — [[lod-vn]]
