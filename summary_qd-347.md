---
title: "Quyết định 347/QĐ-BXD (Hướng dẫn chi tiết BIM)"
aliases: ["QD 347", "QĐ 347/QĐ-BXD", "Vietnam BIM Guide 347"]
tags: ["#bim", "#qd347", "#vietnam", "#standard", "#summary"]
type: summary
source: "https://www.quangninh.gov.vn/So/soxaydung/Trang/ChiTietTinTuc.aspx?nid=5361"
status: draft
created: 2026-04-18
updated: 2026-11-30
---

# Quyết định 347/QĐ-BXD — Hướng dẫn chi tiết áp dụng BIM

> **TL;DR:** QĐ 347/QĐ-BXD (2021) là hướng dẫn chi tiết BIM tại Việt Nam cho Dân dụng + Hạ tầng đô thị: mã màu MEP, quy trình clash detection có dung sai, và hệ LOD Việt hóa (hình học tách khỏi phi hình học) ánh xạ vào 4 giai đoạn thiết kế bản địa.

## Nội dung tóm tắt

`[VN-BXD:verified]` Đây là **hướng dẫn tham khảo cho công trình dân dụng và hạ tầng kỹ thuật đô thị**, không phải một “tiêu chuẩn cơ sở” hay quy chuẩn BIM toàn quốc (bản PDF 158 trang, bìa tr.2, phạm vi tr.8). `status: draft` là trạng thái biên tập trang. Tra nghĩa vụ pháp lý theo [[summary_nd-217-2026]] và [[summary_tt-34-2026]]; chọn yêu cầu kỹ thuật theo đúng công trình, giai đoạn và hợp đồng.

### 1. Dân dụng: Kiến trúc - Kết cấu - Cơ điện
`[VN-BXD:verified]` Cung cấp bộ quy định cứng tay cho nhóm làm nghề:
- **Định dạng mở:** IFC/DXF (Kiến trúc, kết cấu), BCF (phối hợp va chạm), gbXML (năng lượng).
- **Mã màu MEP:** Gắn mã màu RGB cụ thể (vd: nước lạnh 0,63,255; nước nóng 255,60,60; báo cháy 255,0,0) tham khảo từ chuẩn GSA Mỹ.
- **Xử lý xung đột (Clash detection):** Hướng dẫn quy trình phối hợp và dung sai tham khảo (100 mm ở TK Kỹ Thuật, 50 mm lúc Đấu thầu; Bảng tại mục 7.4, PDF tr.40). Phạm vi kiểm tra từng hệ thống phải được xác định trong EIR/BEP, không coi một dung sai minh họa là giới hạn pháp lý chung.

### 2. Hạ tầng kỹ thuật (Giao thông, Cấp thoát nước)
Quy định cực kỳ tỉ mỉ về mô hình bề mặt (Surface topology): 
- Với đoạn cong bán kính 1–39 m, Bảng 5 hướng dẫn khoảng cách R/40, tối thiểu 0,5 m (PDF tr.44); không diễn giải mọi R dưới 39 m đều dùng khoảng cách 0,5 m.
- **Ví dụ hạ tầng:** Phụ lục 03 có bảng ví dụ đường bộ/đường sắt với LOD 300/350/400 theo giai đoạn (PDF tr.122). Đây không phải một mức bắt buộc chung cho mọi công trình giao thông.
- Phụ lục 04 trình bày mức độ phát triển thông tin **phi hình học cho công trình cầu** (PDF tr.150–157), không phải một thư viện quy chuẩn riêng.

### 3. Vấn đề LOD 
`[VN-BXD:verified]` QĐ 347 tham khảo **BIMForum (2019) Level of Development Specification** (mục 2, PDF tr.10). Phụ lục 01 về hình học dân dụng, Phụ lục 02 về thuộc tính dân dụng; Phụ lục 03 có cả LOD/LOI cho một số cấu kiện hạ tầng và Phụ lục 04 về thông tin phi hình học cầu (PDF tr.51–157). Không xem bốn phụ lục là hai cặp hình học/phi hình học hoàn toàn đối xứng.
- *(Xem chi tiết tại [[lod-vn]])*

## Quan hệ

- **Companion (hướng dẫn chung hiện hành):** [[summary_qd-1986]] *(thay thế [[summary_qd-348]] từ 18/11/2026; không tuyên bố thay thế QĐ 347)* và bộ mẫu [[template-eir-qd1986-2026]], [[template-bep-qd1986-2026]]; hướng dẫn chung cùng thời kỳ 2021 đã bị thay thế: [[summary_qd-348]].
- **Relates to:** [[bim-delivery-roles]] (Vai trò thành viên), [[loin]].
- **New concepts:** [[lod-vn]]

## Nguồn

- [Sở Xây dựng Quảng Ninh đăng Hướng dẫn chi tiết](https://www.quangninh.gov.vn/So/soxaydung/Trang/ChiTietTinTuc.aspx?nid=5361) — PDF “Hướng dẫn chi tiết”, 158 trang; phạm vi tr.8, LOD tr.10, MEP tr.32–40, Phụ lục 01 tr.51–55, Phụ lục 02 tr.56–121, Phụ lục 03 tr.122–149, Phụ lục 04 tr.150–157. `[VN-BXD:verified]` Các ví dụ kỹ thuật cũ ngoài phần đối chiếu này không được coi là đã tái kiểm toán toàn bộ.
