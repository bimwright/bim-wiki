---
title: "AIM — Asset Information Model"
aliases: ["Asset Information Model", "AIM"]
tags: ["#bim", "#iso-19650", "#concept", "#information-model"]
type: concept
source: "[[summary_iso-19650-overview]]"
status: draft
created: 2026-04-18
updated: 2026-11-15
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

## Quan hệ

- **Nguồn thực hành Việt Nam:** [[summary_bim-quang-ngai-2026]], [[summary_bim-dak-lak-2026]] theo địa bàn; đề xuất vận hành trong [[summary_du-thao-huong-dan-bim-2026]] giữ nhãn dự thảo.

- **Parent:** [[bim]]
- **Alternative:** [[pim]] — PIM và AIM là hai trạng thái của cùng một tài sản theo vòng đời
- **Managed in:** [[cde]]
- **Defined by:** [[information-requirements-hierarchy]] — AIR (Asset Information Requirements) quy định thông tin nào phải có trong AIM

## Nguồn

- [[summary_iso-19650-overview]]
- [[summary_iso-19650-1]] — Clauses 5.6 + 3.3.9 `[ISO-CORE:verified]` — AIM là living model cập nhật qua operational life; receives info từ PIM khi close-out; comprises graphical models, non-graphical data, documentation
- [[summary_iso-19650-3]] — Toàn bộ quy trình cập nhật AIM qua trigger events, và aggregation sau mỗi chu kỳ (clause 5.8) `[ISO-CORE:structure]`
