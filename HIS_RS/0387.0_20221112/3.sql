UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình bổ sung thông tin ngày vào nội trú và mã loại khám chữa bệnh cho hồ sơ điều trị có thời gian điều trị nhỏ hơn 4 giờ theo CV số 1445' || CHR(13) || CHR(10) ||
'- 1: Áp dụng'  || CHR(13) || CHR(10) ||
'- 2: áp dụng và không thêm thẻ NGAY_VAO_NOI_TRU' || CHR(13) || CHR(10) ||
'- Khác 1,2: Không áp dụng.'
WHERE KEY = 'XML.EXPORT.4210.NGAY_VAO_NOI_TRU_OPTION';

INSERT INTO HIS_CONFIG (CONFIG_CODE, KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ((SELECT TRIM(TO_CHAR(MAX(TO_NUMBER(CONFIG_CODE))+1, '00000'))FROM HIS_CONFIG),
'MOS.PACS.SEND_WHEN_CHANGE_STATUS','',
'Cấu hình gửi y lệnh sang hệ thống PACS khi xử lý, hủy xử lý.' || CHR(13) || CHR(10) ||
'- 1: Gửi luôn khi xử lý, hủy xử lý, sửa thông tin chung'  || CHR(13) || CHR(10) ||
'- Khác 1: không gửi thông tin',
'HIS.Desktop.Plugins.ServiceReqUpdateInstruction,HIS.Desktop.Plugins.HisExecuteRoom');