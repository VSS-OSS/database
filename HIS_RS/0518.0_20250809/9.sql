UPDATE HIS_CONFIG SET DESCRIPTION='Cấu hình có dạng: <địa chỉ server FHIR>|<tên đăng nhập>|<mật khẩu>|<Đồng bộ kết quả>'|| CHR(13) || CHR(10) ||
'Trong đó: <Đồng bộ kết quả>: Giá trị 1 - Gửi kết quả có phòng xử lý được khai báo trong cấu hình MOS.PACS.ADDRESS (các dịch vụ phải được tích ALLOW_SEND_PACS = 1 ).
Giá trị 2 - Gửi toàn bộ kết quả được xử lý tại chức năng Xử lý dịch vụ' || CHR(13) || CHR(10) ||
'Ví dụ: http://113.161.118.30:8080/iFHIR1/baseR4|client-test|client@fhir123' 
where key='MOS.PACS.FHIR_CONNECT_INFO';