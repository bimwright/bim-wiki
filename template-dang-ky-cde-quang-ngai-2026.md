---
title: "Mẫu đăng ký dự án CDE Quảng Ngãi theo Hướng dẫn 6256/2026"
aliases: ["Mẫu 4 đăng ký CDE Quảng Ngãi 2026"]
tags: ["#bim", "#template", "#quang-ngai", "#cde"]
type: template
source: "https://sxd.quangngai.gov.vn/upload/2006772/20260812/6256_HD-SXD_665d3.pdf"
source_version: "6256/HD-SXD ngày 12/08/2026, Mẫu 4, PDF tr.12"
source_status: published_local
scope: "Đăng ký thiết lập dự án trên CDE Sở Xây dựng Quảng Ngãi; chủ đầu tư lập gửi Sở"
status: draft
created: 2026-11-15
updated: 2026-11-15
---

# Mẫu đăng ký dự án CDE Quảng Ngãi theo Hướng dẫn 6256/2026

> **Nguồn, phiên bản và phạm vi:** Mẫu 4 — Phiếu đăng ký thiết lập dự án trên Hệ thống CDE của Sở Xây dựng, kèm **6256/HD-SXD ngày 12/08/2026**, PDF **tr.12**, địa bàn **Quảng Ngãi**. **Chủ đầu tư lập, gửi Sở Xây dựng khi thiết lập CDE dự án** tại https://qldasxd.quangngai.gov.vn/. Hướng dẫn đã ban hành; `status: draft` là trạng thái biên tập wiki.
>
> Trang giữ đủ sáu mục nguồn; không trình bày phiếu này như thủ tục dùng chung mọi tỉnh. Xem [[summary_bim-quang-ngai-2026]].

## Hướng dẫn điền

`[COMMENTARY]` Nguồn là sáu mục văn xuôi. **Tất cả bảng, placeholder `{{TEN_TRUONG}}`, mã liên kết và checklist là trình bày của bimwright**, không phải bảng in sẵn trong nguồn. Không tự coi việc điền phiếu là đã được cấp tài khoản hoặc duyệt quyền.

1. Điền theo thông tin và phân công đã được dự án xác nhận; nhân thêm dòng người dùng, tổ chức và mốc tiến độ.
2. Nêu đúng nhóm, loại, cấp, vốn và căn cứ áp dụng; không suy từ nhóm dự án thành điều kiện BIM bổ sung.
3. Ghi quyền và thời hạn đúng nhiệm vụ, cùng cách thu hồi khi kết thúc. Gửi qua quy trình thực tế do Sở hướng dẫn; trang wiki không thực hiện đăng ký.

### Nhận diện hồ sơ — bổ sung bimwright

| Trường | Giá trị |
|---|---|
| Mã dự án | {{MA_DU_AN}} |
| EIR — mã / phiên bản | {{EIR_MA}} / {{EIR_PHIEN_BAN}} |
| Phiên bản BEP | {{BEP_PHIEN_BAN}} |
| Ngày lập phiếu | {{NGAY_LAP_PHIEU_CDE}} |

## 1. Thông tin chủ đầu tư

`[VN-LOCAL:verified]` Mẫu 4 mục 1, PDF tr.12. Ghi cơ quan, đơn vị, địa chỉ, người đại diện; đầu mối quản trị CDE dự án có họ tên, chức vụ, điện thoại và thư điện tử.

| Nội dung | Thông tin |
|---|---|
| Tên cơ quan, đơn vị chủ đầu tư | {{CHU_DAU_TU}} |
| Địa chỉ | {{DIA_CHI_CHU_DAU_TU}} |
| Người đại diện | {{NGUOI_DAI_DIEN_CDT}} |
| Họ tên cán bộ đầu mối quản trị CDE | {{HO_TEN_QUAN_TRI_CDE}} |
| Chức vụ đầu mối | {{CHUC_VU_QUAN_TRI_CDE}} |
| Số điện thoại | {{DIEN_THOAI_QUAN_TRI_CDE}} |
| Thư điện tử | {{EMAIL_QUAN_TRI_CDE}} |

## 2. Thông tin dự án

`[VN-LOCAL:verified]` Mẫu 4 mục 2, PDF tr.12.

| Nội dung | Thông tin |
|---|---|
| Tên dự án | {{TEN_DU_AN}} |
| Nhóm dự án | {{NHOM_DU_AN}} |
| Loại và cấp công trình | {{LOAI_CAP_CONG_TRINH}} |
| Nguồn vốn | {{NGUON_VON}} |
| Địa điểm xây dựng | {{DIA_DIEM_XAY_DUNG}} |
| Quyết định / văn bản giao nhiệm vụ chủ đầu tư | {{VAN_BAN_GIAO_NHIEM_VU_CDT}} |
| Mốc chuẩn bị dự án | {{MOC_CHUAN_BI_DU_AN}} |
| Mốc thẩm định | {{MOC_THAM_DINH}} |
| Mốc khởi công | {{MOC_KHOI_CONG}} |
| Mốc hoàn thành dự kiến | {{MOC_HOAN_THANH_DU_KIEN}} |

## 3. Phạm vi áp dụng BIM

`[VN-LOCAL:verified]` Mẫu 4 mục 3, PDF tr.12; đối tượng theo mục 1.2 Hướng dẫn, tr.1–2. Nêu giai đoạn và công trình/hạng mục CDE bắt buộc thuộc công trình cấp I trở lên của dự án đầu tư công hoặc tự nguyện.

| Nội dung | Xác định cho dự án |
|---|---|
| Đối tượng áp dụng theo mục 1.2 và căn cứ | {{DOI_TUONG_CAN_CU_BIM}} |
| Giai đoạn áp dụng | {{GIAI_DOAN_AP_DUNG}} |
| Công trình / hạng mục thiết lập CDE | {{HANG_MUC_CDE}} |
| Thuộc diện CDE bắt buộc hoặc tự nguyện và căn cứ | {{CAN_CU_CDE_BAT_BUOC_TU_NGUYEN}} |

## 4. Danh sách chủ thể đề nghị cấp quyền truy cập

`[VN-LOCAL:verified]` Mẫu 4 mục 4, PDF tr.12. Vai trò có thể gồm khảo sát, thiết kế, thẩm tra, thi công, giám sát, vận hành theo phạm vi; quyền đề nghị xem/tải lên/phê duyệt và thời hạn.

| Tổ chức | Vai trò | Họ tên người dùng | Thư điện tử | Phạm vi quyền đề nghị | Thời hạn sử dụng |
|---|---|---|---|---|---|
| {{TO_CHUC_THAM_GIA}} | {{VAI_TRO_THAM_GIA}} | {{HO_TEN_NGUOI_DUNG}} | {{EMAIL_NGUOI_DUNG}} | {{QUYEN_TRUY_CAP_DE_NGHI}} | {{THOI_HAN_TRUY_CAP}} |

## 5. Phương án CDE

`[VN-LOCAL:verified]` Mẫu 4 mục 5, PDF tr.12. Chọn hệ thống Sở hoặc CDE riêng và mô tả phương án kết nối, chia sẻ, trích xuất dữ liệu mở về Sở nếu dùng riêng.

| Nội dung | Phương án |
|---|---|
| Hệ thống CDE của Sở hoặc CDE riêng | {{LUA_CHON_CDE}} |
| Tên nền tảng nếu dùng CDE riêng | {{TEN_NEN_TANG_CDE_RIENG}} |
| Kết nối về hệ thống Sở | {{PHUONG_AN_KET_NOI_CDE}} |
| Chia sẻ và trích xuất dữ liệu về Sở theo định dạng mở | {{CHIA_SE_TRICH_XUAT_DINH_DANG_MO}} |

## 6. Cam kết

`[VN-LOCAL:verified]` Mẫu 4 mục 6, PDF tr.12. Chủ đầu tư cam kết quản lý, sử dụng tài khoản đúng quy định; chịu trách nhiệm đầy đủ, chính xác, thống nhất dữ liệu đăng tải; bảo đảm an toàn thông tin; thu hồi quyền khi chủ thể kết thúc nhiệm vụ.

**{{CHU_DAU_TU}} cam kết:**

- Quản lý và sử dụng tài khoản đúng quy định.
- Chịu trách nhiệm về tính đầy đủ, chính xác, thống nhất của thông tin, dữ liệu đăng tải.
- Bảo đảm an toàn thông tin.
- Thu hồi quyền truy cập khi chủ thể kết thúc nhiệm vụ.

## Checklist tự kiểm — bổ sung bimwright

- [ ] Đủ sáu mục; đúng địa bàn, chủ đầu tư, dự án và đầu mối quản trị.
- [ ] Có văn bản giao nhiệm vụ và các mốc chuẩn bị/thẩm định/khởi công/hoàn thành.
- [ ] Căn cứ BIM và CDE bắt buộc/tự nguyện được ghi riêng, không mặc định theo nhóm/vốn ngoài quy định.
- [ ] Người dùng, email, vai trò, quyền và thời hạn đã được xác nhận; có trách nhiệm thu hồi quyền.
- [ ] Chọn CDE phù hợp, có phương án liên thông dữ liệu mở khi dùng nền tảng riêng; thống nhất với EIR/BEP.
- [ ] Không ghi việc điền phiếu thành bằng chứng tài khoản/quyền đã được Sở cấp.

## Liên kết và nguồn

- [[summary_bim-quang-ngai-2026]], [[template-eir-quang-ngai-2026]], [[template-bep-quang-ngai-2026]], [[template-nghiem-thu-bim-quang-ngai-2026]].
- [[cde]], [[eir]], [[bep]], [[bim-delivery-roles]].
- [PDF chính thức Hướng dẫn 6256/HD-SXD ngày 12/08/2026](https://sxd.quangngai.gov.vn/upload/2006772/20260812/6256_HD-SXD_665d3.pdf), Mẫu 4 tr.12; số trang PDF tính từ 1. `[VN-LOCAL:verified]` Đối chiếu ảnh nguồn ngày 2026-11-15.
