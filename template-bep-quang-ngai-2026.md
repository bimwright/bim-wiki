---
title: "Mẫu đề cương BEP Quảng Ngãi theo Hướng dẫn 6256/2026"
aliases: ["Mẫu 2 BEP Quảng Ngãi 2026"]
tags: ["#bim", "#template", "#quang-ngai", "#bep"]
type: template
source: "https://sxd.quangngai.gov.vn/upload/2006772/20260812/6256_HD-SXD_665d3.pdf"
source_version: "6256/HD-SXD ngày 12/08/2026, Mẫu 2, PDF tr.9–10"
source_status: published_local
scope: "Đề cương BEP tham khảo địa phương Quảng Ngãi; lập theo EIR dự án"
status: draft
created: 2026-11-15
updated: 2026-11-15
---

# Mẫu đề cương BEP Quảng Ngãi theo Hướng dẫn 6256/2026

> **Nguồn, phiên bản và phạm vi:** Mẫu 2 — Nội dung chính đề cương Kế hoạch thực hiện BIM (BEP), kèm **6256/HD-SXD ngày 12/08/2026**, PDF **tr.9–10**. Hướng dẫn đã ban hành, phạm vi **Quảng Ngãi**; giữ đủ 12 mục nguồn. Mục 2.1 điểm c, PDF tr.3 mô tả BEP chi tiết do tư vấn lập sau trúng thầu trên cơ sở EIR. `status: draft` là trạng thái biên tập trang.
>
> Xem [[summary_bim-quang-ngai-2026]] và [[template-eir-quang-ngai-2026]] để chọn đúng phạm vi và phiên bản.

## Hướng dẫn điền

`[COMMENTARY]` Nguồn là đề cương văn xuôi. **Tất cả bảng nhập liệu, placeholder `{{TEN_TRUONG}}`, mã liên kết và checklist dưới đây là trình bày của bimwright**; không phải bảng được in sẵn trong nguồn. Các ví dụ LOD hoặc bộ môn không tự tạo phạm vi hợp đồng.

1. Điền đủ 12 mục, nhân thêm dòng theo bộ môn/mô hình/mốc; ghi lý do với nội dung không áp dụng.
2. Giữ mã và phiên bản EIR thống nhất; cập nhật BEP khi thay đổi được chấp thuận. Dùng cùng tên sản phẩm, người phụ trách và mốc trong [[midp-tidp]].
3. Mô tả cách thực hiện và kiểm chứng từng yêu cầu EIR; không chỉ sao chép lại tên yêu cầu.

### Nhận diện BEP — bổ sung bimwright

| Trường | Giá trị |
|---|---|
| Mã dự án | {{MA_DU_AN}} |
| Phiên bản BEP | {{BEP_PHIEN_BAN}} |
| Ngày phát hành / người chấp thuận | {{NGAY_PHAT_HANH_BEP}} / {{NGUOI_CHAP_THUAN_BEP}} |

## 1. Thông tin chung dự án

`[VN-LOCAL:verified]` Mẫu 2 mục 1, PDF tr.9.

| Nội dung | Thông tin |
|---|---|
| Tên dự án | {{TEN_DU_AN}} |
| Quy mô | {{QUY_MO_DU_AN}} |
| Chủ đầu tư | {{CHU_DAU_TU}} |
| Tư vấn thiết kế chính | {{TU_VAN_CHINH}} |
| Tư vấn phụ nếu có | {{TU_VAN_PHU}} |
| EIR làm cơ sở — mã và phiên bản | {{EIR_MA}} / {{EIR_PHIEN_BAN}} |

## 2. Mục tiêu BIM của dự án

`[VN-LOCAL:verified]` Mẫu 2 mục 2, PDF tr.9. Xác nhận lại mục tiêu EIR để các bên thống nhất định hướng.

| Mục tiêu theo EIR | Cách đáp ứng trong dự án |
|---|---|
| {{MUC_TIEU_EIR}} | {{CACH_DAP_UNG_MUC_TIEU}} |

## 3. Tổ chức nhân sự BIM

`[VN-LOCAL:verified]` Mẫu 2 mục 3, PDF tr.9. Lập sơ đồ tổ chức và thông tin nhân sự chính: BIM Manager, Coordinator, các nhóm kiến trúc/kết cấu/MEP theo phạm vi.

Sơ đồ tổ chức nhóm thực hiện BIM: {{SO_DO_TO_CHUC_BIM}}

| Nhóm / vị trí | Họ tên | Chức vụ | Thông tin liên hệ |
|---|---|---|---|
| {{NHOM_VI_TRI_BIM}} | {{HO_TEN_NHAN_SU}} | {{CHUC_VU_NHAN_SU}} | {{LIEN_HE_NHAN_SU}} |

## 4. Trách nhiệm và phạm vi công việc

`[VN-LOCAL:verified]` Mẫu 2 mục 4, PDF tr.9. Phân công tạo mô hình bộ môn, hợp nhất/kiểm tra va chạm, cung cấp thông tin đầu vào và phê duyệt sản phẩm; nêu rõ từng bên.

| Bên / vai trò | Trách nhiệm và phạm vi |
|---|---|
| {{BEN_VAI_TRO}} | {{TRACH_NHIEM_PHAM_VI}} |

## 5. Phạm vi mô hình và LOD

`[VN-LOCAL:verified]` Mẫu 2 mục 5, PDF tr.9. Nêu mô hình từng bộ môn, cấu kiện, thuộc tính và LOD từng giai đoạn. Nguồn đưa ví dụ thiết kế cơ sở LOD 200, thiết kế kỹ thuật 300, bản vẽ thi công 350–400; đây là **ví dụ**, cần chốt theo yêu cầu dự án.

| Mô hình / bộ môn | Giai đoạn | Cấu kiện / phạm vi | Thuộc tính thông tin | LOD đã thống nhất |
|---|---|---|---|---|
| {{MO_HINH_BO_MON}} | {{GIAI_DOAN}} | {{CAU_KIEN_PHAM_VI}} | {{THUOC_TINH_THONG_TIN}} | {{LOD_THONG_NHAT}} |

## 6. Tiêu chuẩn và phần mềm

`[VN-LOCAL:verified]` Mẫu 2 mục 6, PDF tr.9. Danh mục tiêu chuẩn, thư viện đối tượng, phần mềm từng bộ môn và phiên bản; công cụ clash/kiểm tra chất lượng.

| Bộ môn / công việc | Tiêu chuẩn / thư viện | Phần mềm và phiên bản | Công cụ clash / chất lượng |
|---|---|---|---|
| {{BO_MON_CONG_VIEC}} | {{TIEU_CHUAN_THU_VIEN}} | {{PHAN_MEM_PHIEN_BAN}} | {{CONG_CU_KIEM_TRA}} |

## 7. Quy trình phối hợp và trao đổi thông tin trên CDE

`[VN-LOCAL:verified]` Mẫu 2 mục 7, PDF tr.9.

| Nội dung | Phương án thực hiện |
|---|---|
| Hợp nhất mô hình bộ môn thành mô hình tổng hợp | {{QUY_TRINH_HOP_NHAT}} |
| Tần suất tải mô hình lên CDE và phối hợp / phát hiện va chạm | {{TAN_SUAT_CAP_NHAT_PHOI_HOP}} |
| Phản hồi, theo dõi xử lý vấn đề trên mô hình | {{QUY_TRINH_ISSUE}} |
| Đặt tên tệp, cấu trúc thư mục và trạng thái | {{DAT_TEN_THU_MUC_TRANG_THAI}} |
| Phê duyệt, phát hành tài liệu qua các giai đoạn | {{QUY_TRINH_PHE_DUYET_PHAT_HANH}} |

`[COMMENTARY]` Ghi nhận diện CDE và phương án kết nối hệ thống Sở để đối chiếu mục 5 EIR: {{CDE_DU_AN_VA_KET_NOI_SO}}.

## 8. Kế hoạch kiểm soát chất lượng

`[VN-LOCAL:verified]` Mẫu 2 mục 8, PDF tr.9. Giữ đủ kiểm tra va chạm, kiểm chất lượng và thử nghiệm khả năng khai thác/xuất.

| Nhóm kiểm tra | Nội dung và công cụ | Tần suất / mốc | Trách nhiệm tổng hợp và phân giao xử lý |
|---|---|---|---|
| Va chạm | {{NOI_DUNG_CONG_CU_CLASH}} | {{TAN_SUAT_CLASH}} | {{TRACH_NHIEM_XU_LY_CLASH}} |
| Chất lượng mô hình: đủ theo EIR, không trùng phần tử, đúng tọa độ | {{DANH_MUC_KIEM_CHAT_LUONG}} | {{MOC_KIEM_CHAT_LUONG}} | {{TRACH_NHIEM_CHAT_LUONG}} |
| Thử nghiệm trích xuất khối lượng và xuất IFC không lỗi | {{PHUONG_AN_THU_NGHIEM_XUAT}} | {{MOC_THU_NGHIEM_XUAT}} | {{TRACH_NHIEM_THU_NGHIEM}} |

## 9. Tiến độ thực hiện BIM

`[VN-LOCAL:verified]` Mẫu 2 mục 9, PDF tr.9. Tích hợp BIM với tiến độ dự án và các mốc thiết kế cơ sở, thẩm tra, thiết kế kỹ thuật, nộp thẩm định, khởi công; bảo đảm không làm chậm tổng thể.

| Công việc / sản phẩm BIM | Mốc bàn giao | Mốc dự án / thẩm tra / thẩm định / khởi công liên quan | Ràng buộc tiến độ |
|---|---|---|---|
| {{TEN_SAN_PHAM}} | {{NGAY_CHUYEN_GIAO}} | {{MOC_DU_AN_LIEN_QUAN}} | {{RANG_BUOC_TIEN_DO}} |

## 10. Kế hoạch đào tạo, hỗ trợ nếu cần

`[VN-LOCAL:verified]` Mẫu 2 mục 10, PDF tr.10. Đào tạo cơ bản BIM/CDE cho bên chưa có kinh nghiệm; họp kỹ thuật thống nhất cách hiểu.

| Nội dung đào tạo / hỗ trợ / họp | Đối tượng | Kế hoạch |
|---|---|---|
| {{NOI_DUNG_DAO_TAO_HO_TRO}} | {{DOI_TUONG_DAO_TAO}} | {{KE_HOACH_DAO_TAO}} |

## 11. Quy định về bàn giao và quản lý dữ liệu

`[VN-LOCAL:verified]` Mẫu 2 mục 11, PDF tr.10. Xác định sản phẩm từng mốc: mô hình gốc/IFC, bản vẽ, báo cáo theo yêu cầu; đơn vị lưu trữ, thời gian, định dạng lâu dài, bảo mật, sao lưu.

| Sản phẩm / mốc | Định dạng bàn giao | Đơn vị lưu trữ chính | Thời gian và định dạng lưu trữ lâu dài | Bảo mật / sao lưu |
|---|---|---|---|---|
| {{SAN_PHAM_MOC_BAN_GIAO}} | {{DINH_DANG_BAN_GIAO}} | {{DON_VI_LUU_TRU}} | {{THOI_GIAN_DINH_DANG_LUU_TRU}} | {{BAO_MAT_SAO_LUU}} |

## 12. Kế hoạch tích hợp BIM vào giai đoạn sau

`[VN-LOCAL:verified]` Mẫu 2 mục 12, PDF tr.10.

| Nội dung | Kế hoạch thực hiện |
|---|---|
| Định hướng mô hình thông tin phục vụ vận hành AIM | {{DINH_HUONG_AIM}} |
| Cập nhật thiết bị và thông tin bảo trì vào mô hình hoàn công | {{CAP_NHAT_THIET_BI_BAO_TRI}} |
| Hoàn công chuẩn hóa cập nhật CSDL quốc gia | {{KE_HOACH_CAP_NHAT_CSDL}} |
| Bàn giao đơn vị quản lý, vận hành | {{KE_HOACH_BAN_GIAO_VAN_HANH}} |

## Checklist tự kiểm — bổ sung bimwright

- [ ] Đủ 12 mục, đúng địa bàn và phiên bản hướng dẫn; EIR được nhận diện rõ.
- [ ] Nhân sự, trách nhiệm, mô hình, LOD và thuộc tính đáp ứng EIR; ví dụ LOD nguồn đã được dự án xem xét.
- [ ] Quy trình hợp nhất, CDE, issue, kiểm tra và phát hành có cách thực hiện cụ thể.
- [ ] Sản phẩm và mốc khớp EIR → BEP → MIDP/TIDP; có kiểm clash, chất lượng, xuất IFC/khối lượng.
- [ ] Có đào tạo nếu cần, lưu trữ/bảo mật/sao lưu, hoàn công/AIM/CSDL và bàn giao vận hành.

## Liên kết và nguồn

- [[summary_bim-quang-ngai-2026]], [[template-eir-quang-ngai-2026]], [[template-nghiem-thu-bim-quang-ngai-2026]], [[template-dang-ky-cde-quang-ngai-2026]].
- [[bep]], [[eir]], [[midp-tidp]], [[cde]], [[lod-vn]], [[loin]], [[pim]], [[aim]].
- [PDF chính thức Hướng dẫn 6256/HD-SXD ngày 12/08/2026](https://sxd.quangngai.gov.vn/upload/2006772/20260812/6256_HD-SXD_665d3.pdf), Mẫu 2 tr.9–10; mục 2.1 điểm c tr.3. `[VN-LOCAL:verified]` Số trang PDF tính từ 1; đối chiếu ảnh ngày 2026-11-15.
