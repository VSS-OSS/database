UPDATE HIS_CONFIG_BK SET DESCRIPTION = 'Cấu hình phiên bản HL7 sử dụng để tích hợp hệ thống PACS' || CHR(13) || CHR(10) ||
'1: Phiên bản 2.3.1' || CHR(13) || CHR(10) ||
'2: Phiên bản 2.4' || CHR(13) || CHR(10) ||
'3: Phiên bản 2.7' || CHR(13) || CHR(10) ||
'4: Phiên bản 2.3.1 VNPT' WHERE KEY = 'MOS.PACS.HL7VERSION';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình khai báo thông tin kết nối hệ thống PACS bằng API. Các giá trị khai báo theo thứ tự <Tên phần mềm>|<Api gửi chỉ định>|<Api hủy chỉ định>|<Api cập nhật bệnh nhân>|<Api cập nhật kết quả>|<tài khoản>|<mật khẩu>
Ví dụ: VRPACS|services/hl7/2.7/omi|services/hl7/2.7/omi|services/hl7/2.7/adt|services/hl7/2.7/oru'  WHERE KEY = 'MOS.PACS.API_INFORMATION';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình phiên bản HL7 sử dụng để tích hợp hệ thống PACS' || CHR(13) || CHR(10) ||
'1: Phiên bản 2.3.1' || CHR(13) || CHR(10) ||
'2: Phiên bản 2.4' || CHR(13) || CHR(10) ||
'3: Phiên bản 2.7' || CHR(13) || CHR(10) ||
'4: Phiên bản 2.3.1 VNPT' WHERE KEY = 'MOS.PACS.HL7VERSION';

COMMIT;