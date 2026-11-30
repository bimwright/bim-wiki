---
title: "MIDP & TIDP — Information Delivery Plans"
aliases: ["MIDP", "TIDP", "Master Information Delivery Plan", "Task Information Delivery Plan", "Kế hoạch giao nộp thông tin"]
tags: ["#bim", "#iso-19650", "#concept", "#midp", "#tidp", "#delivery-planning"]
type: concept
source: "[[summary_iso-19650-1]]"
status: draft
created: 2026-04-18
updated: 2026-11-30
---

# MIDP & TIDP — Information Delivery Plans

> **TL;DR:** TIDP (per task team) và MIDP (aggregated by Lead Appointed Party) là hai tài liệu lập kế hoạch giao nộp thông tin — định nghĩa AI produce WHAT containers, WHEN, và HOW trong suốt dự án.

## Khái niệm cốt lõi

### TIDP — Task Information Delivery Plan

`[ISO-CORE:structure]` Mỗi task team lập 1 TIDP cho phạm vi công việc của mình:

| Element | Nội dung |
|---------|---------|
| **Container list** | Tất cả [[information-container]] task team sẽ produce |
| **Sequence** | Thứ tự production |
| **Dependencies** | Dependency nội bộ và từ external sources |
| **Duration** | Thời gian production |
| **Format** | Định dạng deliverable |
| **Dates** | Ngày giao nộp |
| **Responsibilities** | Assigned individuals |
| **LOIN** | [[loin]] cho từng container (per [[eir]]) |

### MIDP — Master Information Delivery Plan

`[ISO-CORE:structure]` Lead Appointed Party aggregate tất cả TIDPs thành 1 tài liệu trung tâm:

- Combine ALL task teams' TIDPs
- Show complete sequence of all deliverables
- Identify WHEN information is exchanged (aligned với key decision points)
- Serve as project's **information roadmap**

### Planning sequence (Clause 10)

```
Federation Strategy
    ↓
ICBS (Information Container Breakdown Structure)
    ↓
High-Level Responsibility Matrix (Lead Appointed Party level)
    ↓
Detailed Responsibility Matrix (task team level)
    ↓
TIDPs (per task team) ← Appointed Party
    ↓
MIDP (aggregate) ← Lead Appointed Party
```

## Chi tiết / Triển khai

### Khi nào lập MIDP/TIDP

`[ISO-CORE:structure]` Established tại **Part 2 Stage 5.4** (Appointment):
- Stage 5.3 (Tender response): Pre-appointment BEP đã có draft MIDP sơ bộ
- Stage 5.4 (Appointment): Confirmed BEP → MIDP + TIDPs được finalize
- Stage 5.5 (Mobilization): Mobilize resources theo MIDP
- Stage 5.6–5.7: Execute và deliver theo MIDP/TIDP schedule

### Information exchanges và Key Decision Points

`[ISO-CORE:structure]` Exchanges xảy ra tại pre-defined decision points (3.2.14) aligned với:
- Project stage gates
- Contractual deliverable dates
- Key decision points in [[eir]]

MIDP phải sync với project programme — thường tích hợp với project management schedule.

### Responsibility Matrix (liên quan)

Hai cấp (per Clause 10.3):
- **High-level:** Which Lead Appointed Party chịu trách nhiệm major components
- **Detailed:** Which task team chịu trách nhiệm từng individual container

RACI-type: Responsible · Accountable · Consulted · Informed.

## Áp dụng trong hồ sơ Việt Nam

`[COMMENTARY]` Với hồ sơ Việt Nam, mỗi dòng giao nộp nên nối yêu cầu EIR → sản phẩm BEP → tệp/định dạng → người lập/kiểm/duyệt → mốc thủ tục → phiên bản/bằng chứng giao nhận. Tra các thời điểm riêng ở [[summary_tt-39-2026]], không áp một hạn chung cho mọi loại hồ sơ. Tách mốc phát hành qua [[cde]], cập nhật CSDL và bàn giao vận hành theo [[summary_nd-217-2026]].

`[VN-BXD:verified]` Theo hướng dẫn chung hiện hành **[[summary_qd-1986]]** (Mục `2.4`, `5.4` và Phụ lục 04 — [[template-bep-qd1986-2026]], thay [[summary_qd-348]] từ 18/11/2026):
- **Mẫu TIDP mới hoàn toàn (`Biểu mẫu 05` PL 04, 7 cột):** `STT | Tên/tiêu đề thông tin chuyển giao | LOIN | Nội dung công việc | Thời gian chuyển giao | Mốc | Bộ phận/đơn vị thực hiện` — mỗi nhà thầu thiết kế, nhà thầu phụ, nhà cung cấp lập TIDP cho phạm vi của mình rồi gửi tổng thầu/nhà thầu chính (hoặc tư vấn BIM ở DBB) tổng hợp vào MIDP với **5 mốc tối thiểu sau ký hợp đồng** (nhận đầu vào, kết thúc thiết kế, mua sắm, thi công/lắp đặt theo kỳ/hạng mục, chạy thử–nghiệm thu–bàn giao).
- **Cập nhật `Biểu mẫu 04` MIDP (`22 cột`):** mỗi giai đoạn chuyển giao thông tin gồm 5 cột con (`Bên chủ trì | Ngày chuyển giao | LOD-G | LOD-I | DOC` — thay cho 3 cột dùng `LOD` của QĐ 348); cột đặt tên được mở rộng thành **`Cao trình/ Vị trí/ Lý trình`**, ngày mẫu đổi thành `dd/mm/yyyy`, và thống nhất quy tắc đặt tên tệp **7 trường + `…`** theo `TCVN 14177-2:2024` (EIR `Bảng 12` đã bỏ trường `Công trình` để khớp 100% với MIDP).
- **Mở rộng Bảng tra mã MIDP (`tr. 181`):**
  - **Khối tích / Hệ thống:** mở rộng từ 5 mã cũ (`ZZ, XX, AR, ST, BR`) — bỏ `AR`, `ST` — lên **16 mã theo loại công trình/hạng mục** (`ZZ, XX, SI, BD, HW, RL, BR, TN, AP, PT, WS, SD, UT, WR, PW, LS`).
  - **Cao trình / Vị trí / Lý trình:** mở rộng từ 2 mã cũ (`ZZ, XX`) lên **10 mã** (`ZZ, XX, 00, 01–99, B1–B9, MZ, RF, Kxxx [Km], Dxx [đoạn tuyến], Pxx [trụ/mố/điểm]`).
  - Giữ nguyên **23 mã Loại/Kiểu** (`AF..VS`) và **18 mã Vai trò đảm nhiệm** (`A..Z`).

## Quan hệ

- **Bảng điền hiện hành (QĐ 1986/QĐ-BXD):** `Biểu mẫu 04 (MIDP)` và `Biểu mẫu 05 (TIDP)` trong [[template-bep-qd1986-2026]], đối chiếu cùng [[template-eir-qd1986-2026]] (`Bảng 11–12`, `BM 03`, `BM 05`).
- **Bảng lịch sử & dự thảo trước ban hành:** `Biểu mẫu 04 (MIDP)` trong [[template-bep-qd348-2021]] và [[template-eir-qd348-2021]] thuộc QĐ 348/2021 (MIDP 18 cột dùng LOD, bảng mã 5×2, chưa có mẫu TIDP riêng; chỉ dùng tra hồ sơ trước 18/11/2026); [[summary_du-thao-huong-dan-bim-2026]] là bản dự thảo 2026-09 trước khi hoàn thiện thành [[summary_qd-1986]].

- **Parent:** [[bim-delivery-roles]] — Lead Appointed Party lập MIDP; Appointed Party lập TIDP
- **Contains:** [[information-container]] — TIDP list các containers cần produce
- **References:** [[loin]] — LOIN được specify per container trong TIDP
- **Part of:** [[bep]] — MIDP/TIDP là output của confirmed BEP (Stage 4)
- **Operationalized in:** Part 2 Stage 5.4 — see [[summary_iso-19650-2]]

## Nguồn

- [[summary_iso-19650-1]] — Clauses 10.2–10.4 `[ISO-CORE:structure]`
- [[summary_iso-19650-2]] — Clauses 5.4.4 (TIDP), 5.4.5 (MIDP) `[ISO-CORE:verified]` — cụ thể hóa quy trình lập kế hoạch giao nộp
- [[summary_qd-1986]] — Mục `2.4` & Phụ lục 04 (`5.4`, `BM 04 MIDP` 4 bảng mã `16 × 10 × 23 × 18`, `BM 05 TIDP` 7 cột) `[VN-BXD:verified]` — Ban hành mẫu TIDP riêng và cập nhật MIDP dùng `LOD-G | LOD-I | DOC` (thay QĐ 348 từ 18/11/2026)
- [[summary_bep-template-qd348]] *(lịch sử QĐ 348, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Mẫu BEP 2021 tham chiếu Biểu mẫu 04 (MIDP 18 cột) và nơi lưu MIDP trên CDE
