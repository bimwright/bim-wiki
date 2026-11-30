---
title: "Quyết định 348/QĐ-BXD (Hướng dẫn chung BIM)"
aliases: ["QD 348", "QĐ 348/QĐ-BXD", "Vietnam BIM Guide 348"]
tags: ["#bim", "#qd348", "#vietnam", "#standard", "#summary", "#legacy"]
type: summary
source: "https://www.quangninh.gov.vn/So/soxaydung/Lists/TinTuc/Attachments/5361/1.%20H%C6%B0%E1%BB%9Bng%20d%E1%BA%ABn%20chung.pdf"
status: draft
created: 2026-04-18
updated: 2026-11-30
supersedes: [summary_qd-1057]
superseded_by: summary_qd-1986
---

# Quyết định 348/QĐ-BXD — Hướng dẫn chung áp dụng BIM

> **ĐÃ BỊ THAY THẾ (18/11/2026):** QĐ 348/QĐ-BXD (02/04/2021) đã bị thay thế bởi **QĐ 1986/QĐ-BXD ngày 18/11/2026** (Điều 2, hiệu lực từ ngày ký). Giữ trang này để tra cứu lịch sử và hồ sơ lập trước mốc 18/11/2026. Đối với dự án mới, sử dụng [[summary_qd-1986]].

> **TL;DR:** Hướng dẫn 2021 tổ chức việc chuẩn bị, thực hiện và kiểm tra BIM; Phụ lục 02 có EIR, năng lực, Pre-BEP, trách nhiệm, Phụ lục 03 có BEP và tám biểu mẫu vận hành. Bộ mẫu Markdown điền được được liên kết bên dưới.

## Tình trạng và phạm vi nguồn

`[VN-BXD:verified]` Tài liệu Hướng dẫn chung kèm QĐ 348/QĐ-BXD ngày 02/04/2021; bản PDF tham chiếu đầy đủ **123 trang**, bìa tr.2, mở đầu tr.7. Mở đầu ghi thay **Hướng dẫn tạm thời** công bố theo QĐ 1057/2017; không dùng quan hệ này để suy ra bãi toàn bộ chương trình đào tạo hoặc đề án BIM khác.

`[COMMENTARY]` Đây là hướng dẫn thực hành lịch sử (2021), không tự đặt ngưỡng BIM bắt buộc cho mọi công trình. **Từ ngày 18/11/2026, QĐ 348/QĐ-BXD đã bị thay thế bởi [[summary_qd-1986]] (Điều 2 QĐ 1986/QĐ-BXD, hiệu lực từ ngày ký).** Đối tượng, chuyển tiếp, dữ liệu và chi phí hiện nay tra [[summary_nd-217-2026]], [[summary_tt-34-2026]], [[summary_tt-39-2026]], [[summary_tt-36-2026]], [[summary_tt-38-2026]]. `status: draft` là trạng thái trang, không phải tình trạng pháp lý của tài liệu 2021. Dòng dự thảo lấy ý kiến 09/2026 trước khi ban hành được lưu lịch sử tại [[summary_du-thao-huong-dan-bim-2026]] và theo dõi tại [[vn-bim-legal-watch]].

## Nội dung tóm tắt

`[VN-BXD:verified]` Nội dung chính gồm hướng dẫn chung (mục tiêu, lựa chọn nội dung, chủ thể), chuẩn bị (EIR, đánh giá năng lực, Pre-BEP, BEP) và thực hiện (CDE, tạo lập/phối hợp, kiểm tra, lưu trữ). Xem mục lục PDF tr.4–6 và các phần tương ứng; [[summary_taileu-hdc-2021]] trình bày phần nội dung hướng dẫn.

### CDE và quy ước thông tin

`[VN-BXD:verified]` Mục 3.2 (PDF tr.31–40) mô tả CDE dự án/chủ đầu tư/đơn vị, bốn vùng WIP/Shared/Published/Archived, mã trạng thái và phiên bản. Mục 3.4.4 (tr.42–46) trình bày đặt tên. Các mã và ví dụ trong mẫu là khung để thống nhất trong dự án; không đồng nhất nhãn Published với việc tự động thay hồ sơ giấy theo pháp luật mới.

### Bộ mẫu được kiểm và có trong repo

| Mẫu | Căn cứ trong PDF 123 trang | Bản điền |
|---|---|---|
| EIR: 9 mục chính, 5 biểu mẫu vận hành | Phụ lục 02, tr.68–82 | [[template-eir-qd348-2021]] |
| Năng lực BIM: câu hỏi, nhân sự/công cụ, kinh nghiệm tối thiểu 3 dự án | Phụ lục 02 Mẫu 4a, tr.83–88 | [[template-nang-luc-bim-qd348-2021]] |
| Pre-BEP: 7 mục nội dung tối thiểu | Phụ lục 02 Mẫu 6a, tr.89–90 | [[template-pre-bep-qd348-2021]] |
| Vai trò/trách nhiệm: 38 nhiệm vụ và chú thích RACI | Phụ lục 02 Mẫu 9a, tr.91–93 | [[template-vai-tro-trach-nhiem-qd348-2021]] |
| BEP: 7 mục chính, 8 biểu mẫu vận hành | Phụ lục 03, tr.95–116 | [[template-bep-qd348-2021]] |

`[VN-BXD:verified]` Các phạm vi và số mục theo trực tiếp các trang nguồn trong bảng. Biểu mẫu vận hành EIR/BEP được giữ trong trang tương ứng, không chỉ là liên kết đến một tệp ngoài repo.

## Triển khai

`[COMMENTARY]` Chủ đầu tư chọn EIR; nhà thầu phản hồi bằng Pre-BEP và minh chứng năng lực, rồi thống nhất BEP, phân công và kế hoạch giao nộp. Điền bảng theo phạm vi dự án, không mặc định mọi mục tiêu, mức LOD hay vai trò minh họa là bắt buộc. Placeholder, cách trình bày Markdown, hướng dẫn điền và checklist là phần bổ sung được nhận diện trong từng trang mẫu.

## Quan hệ

- **Nội dung hướng dẫn:** [[summary_taileu-hdc-2021]]; **hướng dẫn chi tiết:** [[summary_qd-347]].
- **Thay hướng dẫn tạm thời:** [[summary_qd-1057]], theo mở đầu tài liệu, PDF tr.7.
- **Khái niệm:** [[eir]], [[bep]], [[cde]], [[midp-tidp]], [[lod-vn]], [[bim-delivery-roles]].
- **Mô tả mẫu:** [[summary_pre-bep-template-qd348]], [[summary_bep-template-qd348]].
- **Văn bản thay thế (18/11/2026):** [[summary_qd-1986]] (Điều 2 QĐ 1986/QĐ-BXD ngày 18/11/2026, hiệu lực từ ngày ký); bộ mẫu mới gồm [[template-eir-qd1986-2026]], [[template-pre-bep-qd1986-2026]], [[template-bep-qd1986-2026]], [[template-vai-tro-trach-nhiem-qd1986-2026]] (Mẫu 4a năng lực BIM đã bị bãi bỏ, tiêu chí đánh giá xem `Bảng 9` mục `2.3.2` tại [[summary_qd-1986]]).
- **Bản dự thảo lịch sử (09/2026, đã hoàn thiện thành QĐ 1986):** [[summary_du-thao-huong-dan-bim-2026]].

## Nguồn

- [Sở Xây dựng Quảng Ninh đăng hai hướng dẫn Bộ Xây dựng](https://www.quangninh.gov.vn/So/soxaydung/Trang/ChiTietTinTuc.aspx?nid=5361).
- [PDF Hướng dẫn chung QĐ 348](https://www.quangninh.gov.vn/So/soxaydung/Lists/TinTuc/Attachments/5361/1.%20H%C6%B0%E1%BB%9Bng%20d%E1%BA%ABn%20chung.pdf): 123 trang, số trang dẫn ở đây tính từ đầu PDF. `[VN-BXD:verified]`
