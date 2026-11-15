---
title: "Mức độ phát triển thông tin (LOD) theo hướng dẫn Việt Nam"
aliases: ["LOD VN", "LOD", "Level of Development VN"]
tags: ["#bim", "#qd347", "#vietnam", "#concept", "#lod"]
type: concept
source: "[[summary_qd-347]]"
status: draft
created: 2026-04-18
updated: 2026-11-15
---

# Mức độ phát triển thông tin LOD (Hướng dẫn Việt Nam)

> **TL;DR:** QĐ 347 hướng dẫn LOD theo cấu kiện và giai đoạn: Phụ lục 01 về hình học, Phụ lục 02 về thuộc tính, Phụ lục 03 về LOD/LOI hạ tầng và Phụ lục 04 về thông tin phi hình học cầu. Không quy đổi tự động một số LOD thành toàn bộ nhu cầu thông tin.

## Khái niệm cốt lõi

- **LOD (Level of Development):** Thước đo quy định tính năng độ chi tiết cấu tạo hữu hình (có nhìn thấy được) và mức độ thông tin nhúng (metadata) mà một phần tử mô hình cần đạt được.
- Được quy chiếu từ văn bản `BIMForum, Level of Development (LOD) Specification 2019 Part I`.
- **4 Giai đoạn thiết kế Việt Nam:** (1) Thiết kế sơ bộ → (2) Thiết kế cơ sở → (3) Thiết kế Kỹ thuật  → (4) Cấp Bản vẽ thi công (BVTC).

## Chi tiết / Triển khai

`[VN-BXD:verified]`
Tại QĐ 347, thay vì định nghĩa chung chung, LOD được băm nhỏ thành các Phụ lục quy chuẩn bảng biểu:

1. **Hình học và hạ tầng (Phụ lục 01; Phụ lục 03 có cả LOD và LOI):**
   - Liệt kê cụ thể từng bộ phận.
   - Chọn mức theo đúng bảng cấu kiện và giai đoạn, không gán một khoảng chung cho mọi mô hình. Phụ lục 03 có ví dụ đường bộ/đường sắt LOD 300/350/400 (PDF tr.122), không phải ngưỡng bắt buộc toàn ngành.

2. **Thông tin phi hình học (Phụ lục 02; Phụ lục 04 riêng cho cầu):**
   - Chứa Master Attribute Palette (Tham số nhận dạng, Tham số định vị, Hình học, Quy cách Kỹ thuật, Vật liệu).
   - Đánh số Phase 2/3/4/5 lên từng thông số trên lưới Bảng phân loại OmniClass. Các trường như số sê-ri được đối chiếu theo giai đoạn trong bảng thuộc tính; không quy đổi Phase 5 thành yêu cầu LOD 500 cho mọi cấu kiện.

3. **Mô hình đặc biệt (Cầu):** Phụ lục 4 cho hạng mục Cầu không dùng đánh số LOD 100-400 mà dùng 3 phase chuyên biệt là Design, Manufacture (Đúc sẵn dầm Super T / dự ứng lực ở xưởng), và Construction nhằm phản ánh thực tiễn thiết kế thi công công trình nhịp lớn tại Việt Nam.

## Áp dụng trong hồ sơ Việt Nam

`[COMMENTARY]` Chọn mức phát triển cho **từng cấu kiện, giai đoạn và mục đích** trong [[eir]]/[[bep]], đồng thời nêu thuộc tính và tài liệu cần giao. LOD trong hướng dẫn 2021 và [[loin]] là hai cách mô tả có liên hệ, không phải các thuật ngữ đồng nghĩa hoặc hai quy định tự động mâu thuẫn. Ngưỡng hình học của quốc phòng được tra riêng tại [[summary_tt-101-2026-bqp]]; không mở rộng sang mọi công trình.

## Quan hệ

- **Theo dõi đề xuất mới:** [[summary_du-thao-huong-dan-bim-2026]] và [[summary_du-thao-tcvn-loin-2026]] là hai dòng **DỰ THẢO** riêng; không dùng chúng để tuyên bố các bảng hướng dẫn 2021 đã bị thay thế.

- **Đối chiếu:** [[loin]] — nhu cầu thông tin theo mục đích; không có phép đổi tự động từ LOD sang LOIN.
- **Parent:** Hướng dẫn chính thức tại [[summary_qd-347]].
- **Detail:** [[lod-levels-vn]] — Định nghĩa LOD 100-500 BIMForum, ánh xạ Phase 2-5 (QĐ 347 Phụ lục 02) ↔ LOD, Bảng tại mục 7.4 %MEP, pattern phụ kiện trễ 1 phase, worked example "MEP LOD 400".

## Nguồn

- [[summary_qd-347]] — Các phụ lục 01, 02, 03, 04 mô tả hệ quy chiếu chuẩn chỉnh cho Việt Nam.
- [[summary_bep-template-qd348]] `[VN-BXD:verified]` — Mục 6 và Biểu mẫu 03 trong mẫu BEP thể hiện bảng LOD theo cấu kiện, bám theo khung chuẩn vận hành dự án
- [[summary_pre-bep-template-qd348]] `[VN-BXD:verified]` — Mẫu Pre-BEP mục 4 yêu cầu chấp thuận hoặc đề xuất sửa mức độ chi tiết trong EIR (PDF tr.89); chi tiết theo từng cấu kiện/giai đoạn được lập trong EIR/BEP
- [[summary_taileu-hdc-2021]] `[VN-BXD:verified]` (Section 3.4.7) — Thuật ngữ chính thức là **"Mức độ phát triển thông tin (LOD)"** (ánh xạ Level of Development, BIMForum); LOD áp dụng cho **từng thành phần mô hình cụ thể, không cho toàn bộ mô hình**; 4 mục đích: định nghĩa thông tin đầu vào, giải thích cho bên liên quan, xác định khả năng sử dụng, tham chiếu trong Hợp đồng và BEP. LOD **bổ sung** cho BEP, không thay thế
- [[summary_qd-1057]] `[VN-BXD:web-verified]` — QĐ 1057 Phần V (2017) dùng thuật ngữ cũ **"Mức độ phát triển (LOD) 100-400"** (không có "thông tin" trong tên); chính thức được đổi thành "Mức độ phát triển thông tin" khi công bố bộ hướng dẫn 2021

## LOID / biến thể thuật ngữ gần

`[COMMENTARY]` Khảo sát toàn bộ 13 raw VN cấp quốc gia (2026-04): **KHÔNG có thuật ngữ "LOID"** trong bất kỳ văn bản nào. Các biến thể gần LOD có thể dễ nhầm:

| Thuật ngữ | Định nghĩa | Nguồn | Có trong repo? |
|---|---|---|---|
| **LOD** — Level of Development | Chất lượng + số lượng + mức chi tiết thông tin mô hình tại từng giai đoạn | BIMForum | ✅ QĐ 347, 348, 1057, TaiLieu_HDC |
| **LOIN** — Level of Information Need | Mức thông tin cần cho mục đích cụ thể | ISO 19650-1 | ✅ Tại [[loin]] (ISO-core); TCVN 14177-1:2024 có thuật ngữ VN nhưng raw TCVN không trong repo |
| **LOI** — Level of Information | Phần phi hình học của LOD | BIMForum (tiền thân) | Gián tiếp trong QĐ 347 Phụ lục 02/04 (LOD phi hình học) |
| **LoD** — Level of Definition | Biến thể UK (PAS 1192) | PAS 1192 | Gián tiếp trong [[pas-1192-mapping]] |
| **LoMD** — Level of Model Detail | Biến thể (ít dùng) | — | ❌ |
| **LOID** | — (không phải thuật ngữ tiêu chuẩn) | — | ❌ |

Nếu văn bản VN cấp ngành khác ban hành sau 2026-04 có dùng LOID hoặc biến thể, cần bổ sung raw + cập nhật bảng này.
