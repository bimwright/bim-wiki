---
title: "Mức độ phát triển thông tin (LOD) theo hướng dẫn Việt Nam"
aliases: ["LOD VN", "LOD", "Level of Development VN"]
tags: ["#bim", "#qd347", "#vietnam", "#concept", "#lod"]
type: concept
source: "[[summary_qd-347]]"
status: draft
created: 2026-04-18
updated: 2026-11-30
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

`[COMMENTARY]` Chọn mức phát triển cho **từng cấu kiện, giai đoạn và mục đích** trong [[eir]]/[[bep]], đồng thời nêu thuộc tính và tài liệu cần giao. Ngưỡng hình học của quốc phòng được tra riêng tại [[summary_tt-101-2026-bqp]]; không mở rộng sang mọi công trình.

`[VN-BXD:verified]` **Bước chuyển tiếp của QĐ 1986/QĐ-BXD (18/11/2026):** [[summary_qd-1986]] thay thế [[summary_qd-348]] (hướng dẫn chung), nhưng **không có điều khoản thay thế [[summary_qd-347]]** (hướng dẫn chi tiết dân dụng và hạ tầng đô thị năm 2021). Trong hướng dẫn chung mới (Mục `3.3.7`, PDF tr. 56–64):
- **LOIN là nguyên lý định hướng** (viện dẫn `ISO 7817-1:2024` & `BIMForum LOD 2025 Part I`), tách 3 thành phần `LOD-G`, `LOD-I`, `DOC`.
- **Thang hình học `LOD-G`** (`Bảng 11`) giữ 5 mức **`100, 200, 300, 350, 400`** (**không dùng LOD 500** — lưu ý QĐ 348 trước đây cũng chỉ có 100–400, không có LOD 500); bổ sung hướng dẫn riêng về `LOD-G` hoàn công (point cloud, GNSS, toàn đạc, vệ tinh).
- **Bãi bỏ Phụ lục LOD riêng:** QĐ 1986 bỏ hoàn toàn phụ lục LOD tách rời (PL 04 của QĐ 348), gộp diễn giải `LOD-G 100–400` trực tiếp vào thân Mục `3.3.7 b)`, còn `LOD-I` bỏ thang số 100–400 để xác định phi số học qua 4 câu hỏi (`Bảng 12`) cùng `DOC` (`Bảng 13`). Các phụ lục cấu kiện của QĐ 347 vẫn dùng tham khảo chi tiết cho dân dụng/hạ tầng đô thị khi ánh xạ vào bảng LOIN mới.

## Quan hệ

- **Hướng dẫn chung hiện hành (thay QĐ 348):** [[summary_qd-1986]] — đặt LOIN làm nguyên lý định hướng (`LOD-G 100–400`, `LOD-I` phi số học, `DOC`) và bỏ Phụ lục LOD riêng; bản dự thảo trước ban hành là [[summary_du-thao-huong-dan-bim-2026]].
- **Dự thảo TCVN độc lập:** [[summary_du-thao-tcvn-loin-2026]] vẫn theo dõi riêng ở trạng thái dự thảo theo quan sát 15/11/2026.

- **Đối chiếu:** [[loin]] — nhu cầu thông tin theo mục đích; không có phép đổi tự động từ LOD sang LOIN.
- **Parent:** Hướng dẫn chi tiết 2021 tại [[summary_qd-347]]; hướng dẫn chung hiện hành tại [[summary_qd-1986]].
- **Detail:** [[lod-levels-vn]] — Định nghĩa LOD 100-500 BIMForum, ánh xạ Phase 2-5 (QĐ 347 Phụ lục 02) ↔ LOD, Bảng tại mục 7.4 %MEP, pattern phụ kiện trễ 1 phase, worked example "MEP LOD 400" và lưu ý chuyển tiếp QĐ 1986.

## Nguồn

- [[summary_qd-1986]] `[VN-BXD:verified]` — Mục `3.3.7` (`Bảng 11–14`) & `Biểu mẫu 03` EIR/BEP: đưa khung LOIN (`LOD-G 100–400`, `LOD-I` 4 câu hỏi, `DOC`), bãi bỏ Phụ lục LOD riêng.
- [[summary_qd-347]] — Các phụ lục 01, 02, 03, 04 mô tả hệ quy chiếu chi tiết năm 2021 cho dân dụng và hạ tầng đô thị.
- [[summary_bep-template-qd348]] *(lịch sử QĐ 348, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Mục 6 và Biểu mẫu 03 trong mẫu BEP 2021 thể hiện bảng LOD theo cấu kiện
- [[summary_pre-bep-template-qd348]] *(lịch sử QĐ 348, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Mẫu Pre-BEP 2021 mục 4 về mức độ chi tiết (PDF tr.89)
- [[summary_taileu-hdc-2021]] *(lịch sử QĐ 348, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` (Section 3.4.7) — Thuật ngữ **"Mức độ phát triển thông tin (LOD)"** năm 2021 (thang 100–400, áp dụng theo thành phần mô hình)
- [[summary_qd-1057]] `[VN-BXD:web-verified]` — QĐ 1057 Phần V (2017) dùng thuật ngữ cũ **"Mức độ phát triển (LOD) 100-400"** (không có "thông tin" trong tên); chính thức được đổi thành "Mức độ phát triển thông tin" khi công bố bộ hướng dẫn 2021

## LOID / biến thể thuật ngữ gần

`[COMMENTARY]` Khảo sát toàn bộ 13 raw VN cấp quốc gia (2026-04) và đối chiếu QĐ 1986 (2026-11): **KHÔNG có thuật ngữ "LOID"** trong bất kỳ văn bản nào. Các biến thể gần LOD có thể dễ nhầm:

| Thuật ngữ | Định nghĩa | Nguồn | Có trong repo? |
|---|---|---|---|
| **LOD** — Level of Development | Chất lượng + số lượng + mức chi tiết thông tin mô hình tại từng giai đoạn | BIMForum | ✅ QĐ 347, 1057 (và QĐ 348 lịch sử); QĐ 1986 chuyển sang `LOD-G 100–400` trong khung LOIN |
| **LOIN** — Level of Information Need | Mức thông tin cần cho mục đích cụ thể | ISO 19650-1 / ISO 7817-1 | ✅ Tại [[loin]] và [[summary_qd-1986]] (`LOD-G`, `LOD-I`, `DOC`); TCVN 14177-1:2024 & ISO 7817-1:2024 được QĐ 1986 viện dẫn |
| **LOI** — Level of Information | Phần phi hình học của LOD | BIMForum (tiền thân) | Gián tiếp trong QĐ 347 Phụ lục 02/04 (LOD phi hình học) |
| **LoD** — Level of Definition | Biến thể UK (PAS 1192) | PAS 1192 | Gián tiếp trong [[pas-1192-mapping]] |
| **LoMD** — Level of Model Detail | Biến thể (ít dùng) | — | ❌ |
| **LOID** | — (không phải thuật ngữ tiêu chuẩn) | — | ❌ |

Nếu văn bản VN cấp ngành khác ban hành sau 2026-04 có dùng LOID hoặc biến thể, cần bổ sung raw + cập nhật bảng này.
