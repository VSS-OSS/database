====================================================================
HƯỚNG DẪN DB - Việc 1/2/20464 lên PROD  (schema VTQ_RS)
>> TẤT CẢ CHẠY TRÊN PROD - KHÔNG cần đụng TEST <<
====================================================================

CHẠY 2 FILE THEO THỨ TỰ (đều trên PROD):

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
- Chạy XONG 2 file DB rồi mới copy bin\ DLL + iisreset (xem README.txt gói).
====================================================================
