---
title: "BIM Delivery Roles (Appointing Party / Lead Appointed Party / Appointed Party)"
aliases: ["BIM roles", "Appointing Party", "Lead Appointed Party", "Appointed Party", "Vai trò BIM", "Bên chỉ định", "Bên được chỉ định"]
tags: ["#bim", "#iso-19650", "#concept", "#roles"]
type: concept
source: "[[summary_iso-19650-overview]]"
status: draft
created: 2026-04-18
updated: 2026-11-30
---

# BIM Delivery Roles

> **TL;DR:** ISO 19650-2 định nghĩa 3 vai trò cốt lõi trong delivery: Appointing Party (chủ — phát hành EIR), Lead Appointed Party (tổng thầu thông tin — lập BEP, MIDP), và Appointed Party (thầu phụ — thực hiện TIDP).

## Khái niệm cốt lõi

- **Appointing Party (Bên chỉ định):** Tổ chức/cá nhân có tài sản xây dựng, hoặc được ủy quyền quản lý tài sản. Phát hành [[eir]] và [[information-requirements-hierarchy]] (OIR/AIR/PIR). Nhận thông tin ở trạng thái Published từ [[cde]]. *Tương đương: chủ đầu tư, asset owner, client.*
- **Lead Appointed Party (Bên được chỉ định chính):** Tổ chức ký hợp đồng trực tiếp với Appointing Party. Chịu trách nhiệm tổng thể về thông tin: lập [[bep]], lập MIDP (Master Information Delivery Plan), phối hợp các Appointed Parties. *Tương đương: tổng thầu, principal designer, lead consultant.*
- **Appointed Party (Bên được chỉ định):** Tổ chức ký hợp đồng với Lead Appointed Party. Thực hiện TIDP (Task Information Delivery Plan) cho phạm vi công việc của mình. *Tương đương: thầu phụ, sub-consultant, specialist contractor.*

### Chuỗi chỉ định (appointment chain)

```
Appointing Party
  └── (appoints) Lead Appointed Party
        └── (appoints) Appointed Party 1
        └── (appoints) Appointed Party 2
        └── ...
```

- **Trong dự án lớn:** Có thể có nhiều chuỗi appointment song song (e.g., architect + engineer + contractor đều là Lead Appointed Parties riêng biệt)
- **Trong dự án nhỏ:** Có thể chỉ có Appointing Party + một Lead Appointed Party duy nhất

## Chi tiết / Triển khai

- **MIDP (Master Information Delivery Plan):** Lead Appointed Party lập — tổng hợp toàn bộ TIDPs thành lịch giao nộp thông tin tổng thể cho dự án
- **TIDP (Task Information Delivery Plan):** Appointed Party lập — chi tiết hóa thông tin họ sẽ tạo, format, timeline
- **Responsibility matrix:** Lead Appointed Party lập sau appointment (Stage 4) — map deliverables với người/tổ chức chịu trách nhiệm

## Áp dụng trong hồ sơ Việt Nam

`[COMMENTARY]` Trong hồ sơ Việt Nam, ánh xạ vai trò quản lý thông tin với trách nhiệm hợp đồng và chủ thể thủ tục; không mặc định ba vai trò ISO trùng hoàn toàn với chủ đầu tư, tư vấn và nhà thầu. Tra [[summary_nd-217-2026]], [[summary_tt-39-2026]] cho trách nhiệm pháp lý và [[summary_qd-1986]] cho khung vai trò và bảng phân công tham khảo (thay [[summary_qd-348]] từ 18/11/2026). Việc điền RACI không thay thẩm quyền phê duyệt hoặc xác nhận dữ liệu của từng chủ thể.

`[VN-BXD:verified]` Theo **[[summary_qd-1986]]** (Mục `1.3`, `1.3.4`, `Bảng 2–5`, `Phụ lục 01` và `Biểu mẫu 07 EIR / Biểu mẫu 01 BEP`):
- **Vai trò BIM cấp doanh nghiệp & cấp dự án (Mục `1.3.4`, PDF tr. 33–35):**
  - *Cấp doanh nghiệp:* Ban Lãnh đạo; Quản lý BIM (`BIM Manager`); Quản lý hạ tầng CNTT (`IT Manager`); Kiến trúc sư, kỹ sư các chuyên ngành, quản lý thi công.
  - *Cấp dự án:* Chủ đầu tư (hoặc người được giao áp dụng BIM); Kiểm soát viên BIM (`BIM Auditor` — dạng thực thi của Tư vấn BIM về QA/QC và tuân thủ EIR/BEP); Điều phối BIM dự án (`BIM Project Coordinator`); Điều phối BIM bộ môn (`BIM Trade Coordinator`); Quản lý BIM bộ môn (`BIM Trade Manager`); Kỹ thuật viên BIM (`BIM Modeler`).
- **5 rào chắn pháp lý & tổ chức (Mục `1.3.4`, PDF tr. 33–34):**
  1. Các vai trò BIM là vai trò chức năng chuyên môn nội bộ — **không phải chức danh bắt buộc, không phải điều kiện hành nghề hay điều kiện tham gia dự án**.
  2. **Không áp đặt** lên chủ đầu tư, BQLDA, cơ quan chuyên môn về xây dựng hoặc các bên khác; **không yêu cầu bố trí nhân sự riêng hay lập bộ phận/tổ chức bộ máy mới**.
  3. Mỗi đơn vị tự quyết định bố trí; **khuyến khích kiêm nhiệm** (ví dụ chủ trì thiết kế đảm nhận Quản lý BIM bộ môn).
  4. **Tư vấn BIM là chủ thể dự án, không phải một vai trò BIM** trong cấu trúc nội bộ dự án (vì vậy bảng RACI của QĐ 1986 dùng chủ thể `Tư vấn BIM` / `Tư vấn BIM của chủ đầu tư`).
  5. **Không làm thay đổi hay chuyển giao trách nhiệm chuyên môn, trách nhiệm pháp lý** của các chủ thể theo pháp luật và hợp đồng.
- **Hai ma trận RACI độc lập (`BM 07 EIR / BM 01 BEP`):** bỏ ký hiệu `*` và ô gộp `A/R` (mỗi dòng chỉ có 1 `R` và 1 `A`), bổ sung cột `Nhà thầu phụ, nhà cung cấp` và `Đơn vị quản lý vận hành`, tách riêng **Hình thức Tích hợp** (`7 nhóm, 27 nhiệm vụ, 9 cột vai trò`) và **Hình thức DBB** (`6 nhóm, 24 nhiệm vụ, 8 cột vai trò`). Ngoài ra, Mục `2.3.2` (`Bảng 9`) chuyển tiêu chí nhân sự đấu thầu sang khung mở `Chuyên gia …` theo Đề cương nhiệm vụ và bãi bỏ `Mẫu 4a`.

## Quan hệ

- **Bảng phân công hiện hành (QĐ 1986/QĐ-BXD):** [[template-vai-tro-trach-nhiem-qd1986-2026]] — hai ma trận RACI độc lập (Tích hợp: 27 nhiệm vụ / 9 cột; DBB: 24 nhiệm vụ / 8 cột), thuộc `BM 07` của [[template-eir-qd1986-2026]] và `BM 01` của [[template-bep-qd1986-2026]].
- **Bảng phân công lịch sử (đã thay thế):** [[template-vai-tro-trach-nhiem-qd348-2021]] (ma trận 38 nhiệm vụ năm 2021) và [[template-nang-luc-bim-qd348-2021]] (`Mẫu 4a` — đã bị bãi bỏ trong QĐ 1986).

- **Parent:** [[bim]]
- **Issues:** [[eir]] (Appointing Party), [[bep]] (Lead Appointed Party)
- **Works within:** [[cde]] — mọi thông tin đều chảy qua CDE

## Nguồn

- [[summary_iso-19650-overview]]
- [[summary_iso-19650-1]] — Clauses 3.2.3–3.2.7 `[ISO-CORE:verified]` + Clause 8 `[ISO-CORE:structure]` — xác nhận definitions; task team (3.2.7); delivery team có thể assembled by appointing party; capability vs capacity distinction (3.3.18/19); 8 assessment criteria
- [[summary_iso-19650-2]] — Annex A `[ISO-CORE:verified]` — Information management assignment matrix map toàn bộ các Activity 5.1-5.8 cho 4 roles
- [[summary_iso-19650-3]] — Introduction `[ISO-CORE:structure]` — Vị trí Appointing party trong Part 3 lúc này là Asset owner, nhà vận hành hoặc outsourced FM
- [[summary_iso-19650-5]] — Clause 5.1 và Clause 9 `[ISO-CORE:structure]` — Khẳng định cần một "security governance lead" riêng có trách nhiệm đè trên lên framework thông thường. Quy định rõ nghĩa vụ áp tải Security requirement xuống cho các Appointed Parties.
- [[summary_iso-19650-6]] — Introduction `[ISO-CORE:verified]` — Định nghĩa khía cạnh H&S (chống thương vong, nguy hiểm) là một "collective responsibility" (trách nhiệm tập thể) do toàn bộ supply chain thực thi chung chứ không giao khoán cho duy nhất một role Appointed party nào
- [[summary_qd-1986]] — Mục `1.3`, `1.3.4`, `Bảng 2–5`, `Phụ lục 01` & `BM 07 EIR / BM 01 BEP` `[VN-BXD:verified]` — Quy định vai trò cấp doanh nghiệp/dự án, 5 rào chắn pháp lý và 2 ma trận RACI Tích hợp (27 nhiệm vụ) / DBB (24 nhiệm vụ), thay QĐ 348 từ 18/11/2026
- [[summary_qd-347]] — Khoản 4.1 `[VN-BXD:verified]` — Rẽ nhánh Appointed Party ra 2 chức danh thực thi: Kỹ thuật viên BIM (Modeller cho việc vẽ model cập nhật sau va chạm) và Điều phối BIM (Coordinator cho việc đầm chéo báo cáo giao cắt và chủ trì họp dung sai)
- [[summary_revit-handover]] — Quy định phân quyền rõ rệt lúc giao thoa CDE: Chỉ Kỹ thuật viên BIM (Modeler) có quyền thao tác kỹ thuật rọn rác trước cửa Gate; Cấp Quản lý (Leader hoặc BIM Coordinator) là người nắm quyền cầm "Checklist" soát thẻ Approve mở cho qua cửa Gate (WIP → Shared, Shared → Published).
- [[summary_bep-template-qd348]] *(lịch sử QĐ 348, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Mẫu BEP 2021 cung cấp ma trận RACI 38 nhiệm vụ và danh mục liên hệ/vai trò BIM
- [[summary_pre-bep-template-qd348]] *(lịch sử QĐ 348, đã bị QĐ 1986 thay thế)* `[VN-BXD:verified]` — Mẫu Pre-BEP 2021 có phần tổ chức BIM / trách nhiệm theo Mẫu 6a/9a
