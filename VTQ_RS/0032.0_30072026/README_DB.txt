====================================================================
HƯỚNG DẪN DB - Việc 1/2/20464 lên PROD  (schema VTQ_RS)
>> TẤT CẢ CHẠY TRÊN PROD - KHÔNG cần đụng TEST <<
====================================================================

CHẠY 3 FILE THEO THỨ TỰ 01 -> 02 -> 04 (đều trên PROD; 03 chỉ khi cần):

┌───┬──────────────────────────────┬──────────────────────────────────────────┐
│ # │ File                         │ Mục đích                                   │
├───┼──────────────────────────────┼──────────────────────────────────────────┤
│ 1 │ 01_PROD_create_tables.sql    │ Tạo ĐỦ 6 bảng mới + sequence + trigger +   │
│   │                              │ index: VTQ_SERVICE_TYPE, VTQ_SERVICE,      │
│   │                              │ VTQ_SERVICE_PLACE, VTQ_SERVICE_TICKET,     │
│   │                              │ VTQ_INVOICE_ISSUING_UNIT, VTQ_EINVOICE_INFO│
├───┼──────────────────────────────┼──────────────────────────────────────────┤
│ 2 │ 02_PROD_alter_columns.sql    │ Thêm cột vào bảng CŨ:                      │
│   │                              │  VTQ_VISIT_PLACE (IS_INVOICE_USING_UNIT,   │
│   │                              │   IS_MULTI_TYPE_GROUP, IS_MULTI_SERVICE)   │
│   │                              │  VTQ_TICKET (EINVOICE_INFO_ID,             │
│   │                              │   GROUP_TICKET_CODE/NUMBER)                │
│   │                              │  + phòng thủ cột HĐ cho VTQ_SERVICE /      │
│   │                              │   VTQ_SERVICE_TICKET (E_INVOICE_NO,        │
│   │                              │   E_PATTERN, E_SERIAL, EINVOICE_TIME,      │
│   │                              │   INVOICE_ISSUING_UNIT_ID, VIR_PRINT_CODE) │
├───┼──────────────────────────────┼──────────────────────────────────────────┤
│ 4 │ 04_PROD_service_einv_unit.sql│ Tạo bảng VTQ_SERVICE_EINV_UNIT (đơn vị     │
│   │  *** BẮT BUỘC cho vé DV ***   │ PHÁT HÀNH HĐ vé dịch vụ: provider CID +    │
│   │                              │ tài khoản + loại HĐ + mẫu số/ký hiệu).     │
│   │                              │ THIẾU bảng này -> KHÔNG xuất được HĐ vé DV.│
└───┴──────────────────────────────┴──────────────────────────────────────────┘

┌───┬──────────────────────────────┬──────────────────────────────────────────┐
│ 3 │ 03_PROD_fix_id_generation.sql│ CHỮA LÀNH cơ chế sinh ID (chạy khi gặp     │
│   │ (chạy khi cần / sau 1+2)     │ lỗi ORA-00001 trùng khóa, hoặc sau khi lỡ  │
│   │                              │ tạo trigger trùng). Tự: gỡ trigger/seq     │
│   │                              │ TRÙNG (TRG_/SEQ_) + đẩy sequence vượt      │
│   │                              │ MAX(ID) cho cả 6 bảng. An toàn chạy lại.   │
└───┴──────────────────────────────┴──────────────────────────────────────────┘

>> NẾU PROD ĐANG LỖI ORA-00001 (do đã lỡ chạy bản 01 cũ tạo trigger trùng):
   chỉ cần chạy file 03 -> hết lỗi. File 03 là "nút bấm an toàn" dọn mọi vấn đề ID.

GHI CHÚ
- VTQ_SERVICE_TICKET.VIR_PRINT_CODE là CỘT ẢO sinh mã QR "SV|serviceId|guid"
  khi IS_GEN_QR=1 (khớp cách soát vé). Biểu thức đã viết sẵn trong file 01 ->
  KHÔNG cần lấy từ TEST nữa.
- Trigger VTQ_SERVICE_TICKET tự sinh ID + set EXPORT_TIME (yyyyMMddHHmmss).
- ORA-00955 (name is already used) = đối tượng đã tồn tại -> BỎ QUA, chạy tiếp.
- KHÔNG đặt FK cho VTQ_SERVICE.INVOICE_ISSUING_UNIT_ID (để cột thường).
  Cột này TRỎ tới VTQ_SERVICE_EINV_UNIT.ID (bảng file 04), KHÔNG phải
  VTQ_INVOICE_ISSUING_UNIT (danh mục người mua).
- Chạy XONG 01+02+04 rồi mới copy bin\ DLL + iisreset (xem README.txt gói).

CẤU HÌNH SAU KHI CHẠY DB (để vé DV xuất được HĐ):
- Vào web "Đơn vị phát hành hóa đơn" tạo đơn vị với TÀI KHOẢN CID THẬT CỦA PROD
  (user/mật khẩu/mẫu số/ký hiệu do nhà cung cấp cấp cho môi trường PROD - KHÁC demo).
  Mật khẩu nhập qua web để hệ thống tự mã hóa (không sửa thẳng cột *_ENCRYPT).
- Vào web "Quản lý dịch vụ" gán đơn vị phát hành cho từng dịch vụ (INVOICE_ISSUING_UNIT_ID).
- EINVOICE_OPTION vé DV: 1=NORMAL, 2=GDT (đúng loại nhà cung cấp cấp).
====================================================================
