---
title: "AIM — Asset Information Model"
aliases: ["Asset Information Model", "AIM"]
tags: ["#bim", "#iso-19650", "#concept", "#information-model"]
type: concept
source: "[[summary_iso-19650-overview]]"
status: draft
created: 2026-04-18
updated: 2026-11-30
---

# AIM — Asset Information Model

> **TL;DR:** AIM là mô hình thông tin của tài sản trong giai đoạn vận hành và bảo trì; được khởi tạo từ PIM khi bàn giao và duy trì cập nhật suốt vòng đời tài sản.

## Khái niệm cốt lõi

- **Định nghĩa:** Information model tích lũy và cập nhật trong giai đoạn vận hành, bảo trì, và kết thúc vòng đời tài sản (ISO 19650-1, clause 3.3.9)
- **Giai đoạn:** Tương ứng ISO 19650-3 (Operational phase) — liên tục trong suốt vòng đời tài sản
- **Nguồn gốc:** Được init từ authorized [[pim]] tại thời điểm bàn giao (stage 5.8 của ISO 19650-2)
- **Cập nhật:** Mỗi lần có trigger event (planned maintenance, unplanned repair, asset acquisition), AIM được cập nhật thông qua quy trình ISO 19650-3
- **Yêu cầu thông tin:** Được định nghĩa bởi AIR (Asset Information Requirements) trong [[information-requirements-hierarchy]]

## Chi tiết / Triển khai

- **Trigger events (Part 3):** 3 loại kích hoạt cập nhật AIM:
  - **Planned:** Bảo trì định kỳ — có thể bỏ qua tender nếu dùng framework agreement
  - **Unplanned:** Sự cố khẩn cấp — phải đi qua đầy đủ quy trình 8 giai đoạn
  - **Asset acquisition:** Mua/chuyển nhượng tài sản — verify thông tin rồi proceed to acceptance
- **Phân biệt với PIM:** AIM là thông tin *thực tế* của tài sản đang tồn tại (as-maintained); PIM là thông tin *dự án* đang xây dựng

## Áp dụng trong hồ sơ Việt Nam

`[COMMENTARY]` Bàn giao sang AIM cần kiểm tra khả năng dùng dữ liệu cho vận hành, bảo trì theo yêu cầu dự án; không chỉ đổi tên tệp mô hình hoàn công. Đối chiếu [[summary_nd-217-2026]] Điều 8 khoản 5 điểm đ và [[summary_tt-39-2026]] để phân biệt tập dữ liệu vận hành với hồ sơ quản lý nhà nước. Thuật ngữ AIM trong [[summary_nd-352-2026]] được nguồn diễn đạt là hệ thống quản lý tài sản; phải xác định rõ phạm vi khi tích hợp.

`[VN-BXD:verified]` **[[summary_qd-1986]]** (ban hành ngày 18/11/2026, thay [[summary_qd-348]]) chính thức đưa toàn bộ chu trình hoàn công sang vận hành (**AIM**) vào hướng dẫn chung toàn quốc:
- **Mục `3.3.9` Mô hình BIM hoàn công (2 nhánh riêng):** *(a)* Phục vụ quản lý vận hành–bảo trì (2 bước: cập nhật hiện trạng thực tế bằng quét laser, GNSS, toàn đạc, UAV, LiDAR… và tích hợp thông tin tài sản kèm mã QR, rà soát trong chạy thử/vận hành ban đầu/bảo hành); *(b)* Phục vụ quản lý nhà nước & CSDL quốc gia (5 nhóm yêu cầu tối thiểu, không đòi hỏi mức chi tiết O&M hay chế tạo).
- **Mục `3.8` BIM trong Quản lý vận hành (`3.8.1–3.8.4`):** chuyển mô hình hoàn công sang **AIM** (lọc bỏ hạng mục thi công tạm như cốp pha, giàn giáo), gán **Asset ID** duy nhất đồng bộ với CMMS/ERP, tổ chức theo **Cấu trúc phân chia tài sản (*Asset Breakdown Structure*)**, cập nhật thường xuyên qua cơ chế quản lý thay đổi trên CDE, và định hướng liên kết hai chiều với **CMMS** cùng cảm biến **IoT** (`SHM` cho cầu, `SCADA` cho hầm).
- **Đưa `AIR` và `Đơn vị quản lý vận hành` từ đầu dự án:** Mục `2.3.3` & `Bảng 8` EIR bổ sung yêu cầu thông tin **`AIR`** (lấy ý kiến Đơn vị quản lý vận hành ngay từ giai đoạn chuẩn bị dự án theo `Bảng 2`); `Biểu mẫu 03` LOIN có giai đoạn *Chạy thử, hoàn công, bàn giao vận hành* phục vụ lập AIM; và **`Đơn vị quản lý vận hành`** có cột phân vai trực tiếp trong ma trận RACI (`BM 07 EIR / BM 01 BEP`) cũng như quyền đọc (`R`) tại vùng `Published` và `Archived` trên CDE (`Bảng 16–17` EIR / `Bảng 13–14` BEP).
- **Phụ lục 02 & Phần 4:** bổ sung các nội dung áp dụng `1.10` (Mô hình hoàn công), `1.11` (Tạo lập AIM), `1.12` (Quản lý tài sản — EAM/CAFM/CMMS/ERP, QR/RFID, ISO 55000) và `1.13` (Giám sát, phân tích hệ thống — nhóm nâng cao định hướng), cùng định hướng quản trị dữ liệu `OIR → AIR & PIR → EIR` và 5 nhóm thông tin AIM tại `4.2`, `4.5.3` (không mang tính bắt buộc).

## Quan hệ

- **Nguồn thực hành Việt Nam:** [[summary_qd-1986]] (hướng dẫn chung đã ban hành 18/11/2026: mục `3.3.9`, `3.8`, `Phụ lục 02` mục `1.10–1.13`, `Bảng 8` [[template-eir-qd1986-2026]], `BM 03`, [[template-vai-tro-trach-nhiem-qd1986-2026]] và CDE trong [[template-bep-qd1986-2026]]); [[summary_bim-quang-ngai-2026]], [[summary_bim-dak-lak-2026]] theo địa bàn; [[summary_du-thao-huong-dan-bim-2026]] là bản dự thảo 2026-09 trước khi ban hành QĐ 1986.

- **Parent:** [[bim]]
- **Alternative:** [[pim]] — PIM và AIM là hai trạng thái của cùng một tài sản theo vòng đời
- **Managed in:** [[cde]]
- **Defined by:** [[information-requirements-hierarchy]] — AIR (Asset Information Requirements) quy định thông tin nào phải có trong AIM

## Nguồn

- [[summary_iso-19650-overview]]
- [[summary_iso-19650-1]] — Clauses 5.6 + 3.3.9 `[ISO-CORE:verified]` — AIM là living model cập nhật qua operational life; receives info từ PIM khi close-out; comprises graphical models, non-graphical data, documentation
- [[summary_iso-19650-3]] — Toàn bộ quy trình cập nhật AIM qua trigger events, và aggregation sau mỗi chu kỳ (clause 5.8) `[ISO-CORE:structure]`
- [[summary_qd-1986]] — Mục `2.3.3`, `3.3.9`, `3.8`, `4.2`, `4.5.3`, `Phụ lục 02` (`1.10–1.13`) & `Phụ lục 03–04` `[VN-BXD:verified]` — Đưa `AIR`, `Asset Breakdown Structure`, liên kết CMMS/IoT và vai trò `Đơn vị quản lý vận hành` vào hướng dẫn chung Việt Nam từ 18/11/2026
