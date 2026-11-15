---
title: "Mẫu EIR Quảng Ngãi theo Hướng dẫn 6256/2026"
aliases: ["Mẫu 1 EIR Quảng Ngãi 2026"]
tags: ["#bim", "#template", "#quang-ngai", "#eir"]
type: template
source: "https://sxd.quangngai.gov.vn/upload/2006772/20260812/6256_HD-SXD_665d3.pdf"
source_version: "6256/HD-SXD ngày 12/08/2026, Mẫu 1, PDF tr.8–9"
source_status: published_local
scope: "Mẫu tham khảo địa phương Quảng Ngãi; điều chỉnh theo dự án và hướng dẫn áp dụng"
status: draft
created: 2026-11-15
updated: 2026-11-15
---

# Mẫu EIR Quảng Ngãi theo Hướng dẫn 6256/2026

> **Nguồn, phiên bản và phạm vi:** Mẫu 1 — Nội dung chính đề cương Yêu cầu Thông tin của Chủ đầu tư (EIR), kèm **6256/HD-SXD ngày 12/08/2026**, PDF **tr.8–9**. Hướng dẫn đã ban hành, phạm vi **Quảng Ngãi**; trang giữ đủ tám mục và các nội dung hướng dẫn điền của nguồn. `status: draft` là trạng thái biên tập wiki, không phải dự thảo văn bản.
>
> Tra [[summary_bim-quang-ngai-2026]] để kiểm đối tượng, quy tắc cập nhật và yêu cầu địa phương. Không dùng mẫu này như biểu mẫu bắt buộc toàn quốc.

## Hướng dẫn điền

`[COMMENTARY]` Nguồn là đề cương bằng văn xuôi, không có các bảng nhập liệu dưới đây. **Tất cả bảng, placeholder `{{TEN_TRUONG}}`, mã liên kết hồ sơ và checklist là cách trình bày của bimwright**, không phải phụ lục bảng gốc hay yêu cầu pháp lý bổ sung. Các mục 1–8 giữ nội dung cần điền theo nguồn; chỗ bổ sung ngoài nguồn được đánh dấu riêng.

1. Sao chép và thay placeholder; nhân thêm dòng theo bộ môn, sản phẩm, giai đoạn. Nội dung không áp dụng ghi lý do.
2. Giữ cùng mã dự án, mã/phiên bản EIR trong [[template-bep-quang-ngai-2026]] và kế hoạch [[midp-tidp]]. Không coi ô chưa chốt là đã phê duyệt.
3. Nêu rõ người nhận, thời hạn và tiêu chí kiểm tra cho từng sản phẩm; các ví dụ nguồn không tự trở thành phạm vi hợp đồng.

### Nhận diện tài liệu — bổ sung bimwright

| Trường | Giá trị |
|---|---|
| Tên dự án | {{TEN_DU_AN}} |
| Mã dự án | {{MA_DU_AN}} |
| Chủ đầu tư | {{CHU_DAU_TU}} |
| Mã EIR | {{EIR_MA}} |
| Phiên bản EIR | {{EIR_PHIEN_BAN}} |
| Ngày phát hành / người chấp thuận | {{NGAY_PHAT_HANH_EIR}} / {{NGUOI_CHAP_THUAN_EIR}} |

## 1. Mục tiêu áp dụng BIM

`[VN-LOCAL:verified]` Mẫu 1 mục 1, PDF tr.8. Mô tả mục tiêu chủ đầu tư muốn đạt được; ví dụ nguồn: kiểm soát chi phí, rút ngắn thiết kế, hạn chế xung đột, tối ưu vận hành.

| Mục tiêu dự án | Nội dung và kết quả mong muốn |
|---|---|
| {{MUC_TIEU_BIM}} | {{KET_QUA_MONG_MUON}} |

## 2. Phạm vi và đối tượng áp dụng BIM

`[VN-LOCAL:verified]` Mẫu 1 mục 2, PDF tr.8. Xác định gói thầu/hạng mục và giai đoạn áp dụng: thiết kế cơ sở, thiết kế kỹ thuật, thi công, hoàn công, vận hành tùy dự án; nêu LOD dự kiến từng giai đoạn.

| Gói thầu / hạng mục | Giai đoạn | Phạm vi công việc BIM | LOD dự kiến |
|---|---|---|---|
| {{GOI_THAU_HANG_MUC}} | {{GIAI_DOAN}} | {{PHAM_VI_BIM}} | {{LOD_DU_KIEN}} |

## 3. Sản phẩm và hồ sơ BIM cần bàn giao

`[VN-LOCAL:verified]` Mẫu 1 mục 3, PDF tr.8. Liệt kê sản phẩm cần cung cấp cùng tiến độ: mô hình kiến trúc/kết cấu/MEP/hạ tầng; 2D trích xuất; mô phỏng 4D nếu có; báo cáo xung đột; bảng khối lượng. Chỉ giữ các sản phẩm phù hợp phạm vi được giao.

| Sản phẩm | Bộ môn / hạng mục | Nội dung cần giao | Tiến độ bàn giao |
|---|---|---|---|
| {{TEN_SAN_PHAM}} | {{BO_MON_HANG_MUC}} | {{NOI_DUNG_SAN_PHAM}} | {{NGAY_CHUYEN_GIAO}} |

## 4. Yêu cầu kỹ thuật

`[VN-LOCAL:verified]` Mẫu 1 mục 4, PDF tr.8; giới hạn dung lượng tại mục 2.1 hướng dẫn, tr.3.

| Nội dung | Yêu cầu dự án |
|---|---|
| Phần mềm và phiên bản | {{PHAN_MEM_PHIEN_BAN}} |
| Định dạng nộp: gốc, IFC, PDF hoặc định dạng phù hợp | {{DINH_DANG_NOP}} |
| Hệ tọa độ chung, điểm gốc và cao độ chuẩn | {{HE_TOA_DO_DIEM_GOC_CAO_DO}} |
| Tiêu chuẩn, thư viện đối tượng nếu có | {{TIEU_CHUAN_THU_VIEN}} |
| LOD từng giai đoạn thiết kế | {{LOD_THEO_GIAI_DOAN}} |
| Dung lượng tệp nộp theo mục 2.1 của Hướng dẫn 6256 | Mỗi tệp **không quá 500 MB**; {{PHUONG_AN_TO_CHUC_TEP}} |

`[COMMENTARY]` 500 MB ở đây là yêu cầu **Quảng Ngãi** trong nguồn này, không phải giới hạn toàn quốc suy từ NĐ 217. Phiên bản IFC và tiêu chí thuộc tính cần được dự án xác định; không mặc định LOD thay cho mọi yêu cầu thông tin.

## 5. Yêu cầu về quản lý thông tin và CDE

`[VN-LOCAL:verified]` Mẫu 1 mục 5, PDF tr.8. CDE của dự án trên hệ thống Sở tại https://qldasxd.quangngai.gov.vn/ hoặc CDE riêng kèm phương án kết nối, chia sẻ về hệ thống Sở.

| Nội dung | Quy định dự án |
|---|---|
| CDE dự án / phương án kết nối hệ thống Sở | {{CDE_DU_AN_VA_KET_NOI_SO}} |
| Cập nhật, kiểm tra, phê duyệt, phát hành thông tin giữa các bên | {{QUY_TRINH_THONG_TIN}} |
| Cấu trúc thư mục | {{CAU_TRUC_THU_MUC}} |
| Bốn trạng thái WIP / Shared / Published / Archive | {{QUY_TAC_TRANG_THAI_CDE}} |
| Tần suất họp phối hợp BIM | {{TAN_SUAT_HOP_BIM}} |
| Quy tắc đặt tên tệp | {{QUY_TAC_DAT_TEN}} |
| Quản lý phiên bản | {{QUY_TAC_PHIEN_BAN}} |
| Phân quyền truy cập dữ liệu | {{PHAN_QUYEN_TRUY_CAP}} |

## 6. Nhân sự và năng lực BIM yêu cầu

`[VN-LOCAL:verified]` Mẫu 1 mục 6, PDF tr.8. Nêu yêu cầu kinh nghiệm, chứng chỉ và vị trí chủ chốt theo phạm vi; nguồn nêu BIM Manager, BIM Coordinator và danh sách nhân sự nếu cần.

| Vị trí / nhóm | Kinh nghiệm / năng lực / chứng chỉ yêu cầu | Minh chứng hoặc danh sách cần cung cấp |
|---|---|---|
| {{VI_TRI_BIM}} | {{YEU_CAU_NANG_LUC}} | {{MINH_CHUNG_NHAN_SU}} |

`[COMMENTARY]` Không diễn giải từ “chứng chỉ” trong đề cương này thành một loại chứng chỉ hành nghề BIM bắt buộc cho mọi nhà thầu theo pháp luật. Xác định yêu cầu có căn cứ và phù hợp nhiệm vụ.

## 7. Kiểm tra và nghiệm thu BIM

`[VN-LOCAL:verified]` Mẫu 1 mục 7, PDF tr.8. Quy định nội dung và trách nhiệm tự kiểm của nhà thầu, kiểm tra độc lập của chủ đầu tư; mốc nghiệm thu trung gian/cuối; khắc phục lỗi xung đột hoặc sai khác giữa mô hình và bản vẽ trước nộp hồ sơ.

| Nội dung / mốc kiểm tra | Nhà thầu tự kiểm | Chủ đầu tư kiểm tra độc lập | Mốc nghiệm thu / khắc phục trước nộp |
|---|---|---|---|
| {{NOI_DUNG_KIEM_TRA}} | {{TRACH_NHIEM_TU_KIEM}} | {{TRACH_NHIEM_CDT_KIEM}} | {{MOC_NGHIEM_THU_KHAC_PHUC}} |

## 8. Yêu cầu khác nếu có

`[VN-LOCAL:verified]` Mẫu 1 mục 8, PDF tr.8–9. Giữ cả phần nối sang trang 9 về FM/AIM và CSDL quốc gia.

| Nội dung | Yêu cầu hoặc lý do không áp dụng |
|---|---|
| Bảo mật dữ liệu mô hình | {{YEU_CAU_BAO_MAT}} |
| Quyền sở hữu và quyền khai thác dữ liệu | {{QUYEN_SO_HUU_KHAI_THAC}} |
| Tích hợp mô hình hoàn công vào hệ thống quản lý vận hành FM/AIM | {{YEU_CAU_TICH_HOP_FM_AIM}} |
| Cập nhật CSDL quốc gia về hoạt động xây dựng | {{YEU_CAU_CAP_NHAT_CSDL}} |
| Yêu cầu khác của chủ đầu tư nếu có | {{YEU_CAU_KHAC}} |

## Checklist tự kiểm — bổ sung bimwright

- [ ] Đã xác định địa bàn Quảng Ngãi và căn cứ áp dụng; không dùng mẫu thay cho quyết định về đối tượng BIM.
- [ ] Đủ 8 mục; có sản phẩm, tiến độ, LOD và yêu cầu kỹ thuật/CDE cụ thể.
- [ ] EIR có mã, phiên bản để BEP và kế hoạch giao nộp tham chiếu cùng một bản.
- [ ] Yêu cầu 500 MB được ghi đúng phạm vi địa phương; định dạng, tọa độ và thư viện đã chốt.
- [ ] Có phân công tự kiểm/kiểm độc lập, mốc nghiệm thu, xử lý xung đột và thống nhất bản vẽ.
- [ ] Đã xác định hoàn công, FM/AIM, CSDL, bảo mật và quyền dữ liệu hoặc ghi lý do không áp dụng.

## Liên kết và nguồn

- [[summary_bim-quang-ngai-2026]], [[template-bep-quang-ngai-2026]], [[template-nghiem-thu-bim-quang-ngai-2026]], [[template-dang-ky-cde-quang-ngai-2026]].
- [[eir]], [[bep]], [[cde]], [[lod-vn]], [[loin]], [[midp-tidp]], [[aim]].
- [PDF chính thức Hướng dẫn 6256/HD-SXD ngày 12/08/2026](https://sxd.quangngai.gov.vn/upload/2006772/20260812/6256_HD-SXD_665d3.pdf), Mẫu 1 tr.8–9; mục 2.1 tr.3. `[VN-LOCAL:verified]` Số trang PDF tính từ 1; kiểm nguồn và ảnh biểu mẫu ngày 2026-11-15.
