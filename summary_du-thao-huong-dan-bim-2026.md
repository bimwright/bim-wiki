---
title: "DỰ THẢO — Hướng dẫn chung BIM 2026, bản lấy ý kiến tháng 9"
aliases: ["Dự thảo hướng dẫn BIM 2026", "BIM guide draft 2026-09"]
tags: ["#bim", "#vietnam", "#summary", "#draft", "#guidance"]
type: summary
source: "https://www.moc.gov.vn/vn/Pages/chitietduthao.aspx?iDuThao=1058"
version: "2026-09"
source_status: draft
scope: "Dự thảo Hướng dẫn chung BIM, tệp 140 trang của đợt lấy ý kiến tháng 9/2026"
status: draft
created: 2026-11-15
updated: 2026-11-15
---

# DỰ THẢO — Hướng dẫn chung BIM 2026, bản lấy ý kiến tháng 9

> **DỰ THẢO — chưa dùng làm hướng dẫn đã ban hành.** Trang này tóm tắt đúng tệp **140 trang** gắn với đợt lấy ý kiến **04–17/09/2026**, phiên bản wiki **2026-09**. Bìa PDF tr.1 ghi DỰ THẢO; không có ngày hiệu lực được xác lập bởi việc mở hoặc kết thúc đợt góp ý. `[VN-BXD:verified]` Bìa PDF; `[VN-BXD:web-verified]` trang lấy ý kiến 1058.

> **TL;DR:** Bản thảo kế thừa hướng dẫn QĐ 348, bổ sung cách triển khai theo hợp đồng EC/EPC, vai trò kiểm soát, QA/QC, nhu cầu thông tin và bàn giao/thẩm định. Bộ mẫu đổi cách thể hiện LOD-G, LOD-I và DOC; phải đọc đúng bản thảo, không thay nhãn LOD thành LOIN một cách máy móc.

## Tình trạng và giới hạn nguồn

`[VN-BXD:web-verified]` Trang Bộ Xây dựng 1058 nêu dự kiến hoàn thiện, ban hành hướng dẫn thay tài liệu công bố theo QĐ 348. Tìm kiếm nguồn chính thức được xem ngày **15/11/2026** chưa cho thấy bản ký riêng thay thế trong các kết quả đã đọc. Đây là kết quả có giới hạn, không chứng minh không có văn bản khác ở mọi nguồn. `status: draft` là trạng thái biên tập trang; **nguồn cũng là dự thảo**, được ghi riêng tại `source_status`.

`[COMMENTARY]` Đề xuất trong bản thảo không chứng minh [[summary_qd-348]] đã bị thay. Nghĩa vụ pháp lý hiện được đối chiếu tại [[summary_nd-217-2026]], [[summary_tt-34-2026]], [[summary_tt-39-2026]] và [[vn-bim-legal-watch]].

## Nội dung tóm tắt

### 1. Phạm vi cập nhật thực hành

`[VN-BXD:verified]` Mở đầu bản thảo, PDF tr.6, nêu kế thừa nội dung chủ yếu QĐ 348 và cập nhật thuật ngữ, phương thức hợp đồng, chủ thể, kiểm soát chất lượng, nộp mô hình và LOIN. Phạm vi vẫn là khung tham khảo triển khai BIM cho dự án xây dựng. Mục 1.1.2, PDF tr.12–14, trình bày riêng thiết kế–đấu thầu–thi công và EC/EPC; không coi một sơ đồ tổ chức là phù hợp mặc định mọi hình thức hợp đồng.

`[VN-BXD:verified]` Mục 1.3.4, PDF tr.22–23, phân biệt vai trò cấp doanh nghiệp với cấp dự án, gồm kiểm soát viên BIM, điều phối dự án/bộ môn, quản lý bộ môn và kỹ thuật viên. Bản mẫu RACI tại PDF tr.113–114 và 124–125 có **21 nhiệm vụ theo năm nhóm giai đoạn**, với các cột chủ đầu tư/Ban QLDA, thiết kế, thẩm tra, kiểm soát viên BIM, thi công, giám sát; không sao chép ma trận 38 nhiệm vụ năm 2021 sang bản này.

### 2. Nhu cầu thông tin và các bảng giao nộp

`[VN-BXD:verified]` Mục 3.3.7, PDF tr.46–51, tổ chức nhu cầu theo mục đích sử dụng và từng đối tượng, gồm hình học, thông tin chữ/số và tài liệu. Bản thảo dùng các thang tham chiếu LOD-G và LOD-I, đồng thời lưu ý các đối tượng trong cùng giai đoạn có thể cần mức khác nhau. Đây là cách biểu diễn của **bản hướng dẫn dự thảo này**, không phải một phép tính hay thang LOIN số chung của ISO.

`[VN-BXD:verified]` Mục 6 của mẫu BEP, PDF tr.120, nêu tài liệu đính kèm DOC được xác định tại TIDP và tổng hợp trong MIDP. Các bảng cần đọc cùng nhau:

| Vị trí trong bản thảo | Cấu trúc cần phân biệt |
|---|---|
| EIR mục 5, PDF tr.100 | Đặt yêu cầu theo LOIN; có mục 4.4 cho yêu cầu khác của dự án |
| EIR BM03 tr.106; BEP BM03 tr.127 | Mã/tên/diễn giải cấu kiện và cặp LOD-G/LOD-I tại bốn mốc TKCS, TKKT, TKBVTC, hoàn công; **không có cột DOC trong bảng này** |
| BEP BM04, PDF tr.128–130 | Mỗi mốc giao có bên chủ trì, ngày, LOD-G, LOD-I **và DOC**, cùng trường tệp và mã |

`[COMMENTARY]` Tiêu đề BM03 ở tr.106 dùng cách ghép “mức độ phát triển thông tin (LOIN)” khác tên mục 5. Giữ ghi chú sai khác nguồn; không từ đó kết luận LOD bằng LOIN hoặc tính LOIN bằng cộng LOD-G, LOD-I và DOC. Dòng dự thảo TCVN về nguyên tắc được tóm tắt riêng tại [[summary_du-thao-tcvn-loin-2026]].

### 3. Kiểm tra, giao nộp và vận hành

`[VN-BXD:verified]` Mục 3.3.8 và 3.5, PDF tr.51–52,59–60, mô tả tự kiểm, đánh giá và nghiệm thu dựa EIR/BEP, tính đủ thông tin, khả năng phối hợp và mục đích sử dụng. Mục 3.6, tr.60–61, tổ chức mô hình, tọa độ, dữ liệu, định dạng theo cơ quan có thẩm quyền và báo cáo đi kèm. Đây là nội dung đề xuất trong bản thảo, không phải thủ tục mới đã có hiệu lực.

`[VN-BXD:verified]` Mục 3.8, PDF tr.61–62, nêu chuyển mô hình hoàn công sang AIM, mã tài sản, cập nhật và liên kết hệ thống bảo trì. Mục 3.9, tr.63–64, mô tả BIM hỗ trợ thẩm định và các mức kiểm tra tùy công cụ/dữ liệu. Phần 4, tr.65–72, trình bày định hướng Digital Twin, AI, GIS và OpenBIM; không biến định hướng thành nghĩa vụ mua nền tảng.

## Triển khai

`[COMMENTARY]` Nếu nghiên cứu hoặc điền thử bản thảo, dùng đúng ba mẫu riêng, giữ nhãn **DỰ THẢO 2026-09**:

- [[template-eir-du-thao-huong-dan-2026]] — EIR và các biểu mẫu vận hành, PDF tr.97–110; trách nhiệm tham khảo tr.113–114.
- [[template-pre-bep-du-thao-huong-dan-2026]] — bảy mục phản hồi, PDF tr.111–112.
- [[template-bep-du-thao-huong-dan-2026]] — BEP và tám biểu mẫu, PDF tr.116–136.

`[COMMENTARY]` Tài liệu hướng dẫn 2021 và bản thảo 2026 có phiên bản riêng. Khi dùng cấu trúc đề xuất để tổ chức dự án, ghi rõ phần đã thỏa thuận trong EIR/hợp đồng, phần còn đang nghiên cứu và căn cứ pháp lý được áp dụng; không đổi nhãn tài liệu lấy ý kiến thành mẫu Bộ đã ban hành.

## Quan hệ

- **Đối chiếu bản hướng dẫn đã công bố:** [[summary_qd-348]], [[summary_taileu-hdc-2021]].
- **Dòng dự thảo nguyên tắc LOIN:** [[summary_du-thao-tcvn-loin-2026]].
- **Khái niệm:** [[eir]], [[bep]], [[cde]], [[loin]], [[lod-vn]], [[midp-tidp]], [[pim]], [[aim]].
- **Theo dõi phiên bản/tình trạng:** [[vn-bim-legal-watch]], [[vn-bim-landscape]].

## Nguồn

- [Bộ Xây dựng — lấy ý kiến dự thảo hướng dẫn chung BIM, mục 1058](https://www.moc.gov.vn/vn/Pages/chitietduthao.aspx?iDuThao=1058): đợt 04–17/09/2026. `[VN-BXD:web-verified]` Kết quả chính thức được lập chỉ mục đã xem ngày 15/11/2026; truy cập trực tiếp máy chủ có lỗi trong lượt kiểm, không diễn giải lỗi thành kết luận hiệu lực.
- [Tệp dự thảo được dẫn từ đợt lấy ý kiến](https://drive.google.com/uc?export=download&id=1utoLxWTJRJ4uimBEEki6L1QANx9LdDMJ): bản 140 trang, bìa DỰ THẢO tr.1; các mục/trang chỉ rõ ở trên. `[VN-BXD:verified]` Số trang tính từ đầu PDF, bắt đầu bằng 1.
- [Danh mục dự thảo Bộ Xây dựng](https://moc.gov.vn/vn/Pages/DanhSachDuThaoVanBan.aspx?cmID=1): trạng thái đợt góp ý phải được phân biệt với tình trạng ban hành văn bản.
