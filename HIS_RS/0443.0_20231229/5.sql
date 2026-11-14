UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình lấy thông tin ở trường NGAY_KQ ở XML3 đối với Vật tư khi xuất XML4210'|| CHR(13) || CHR(10) ||
'- 0: Lấy theo thời gian kết thúc của y lệnh.'|| CHR(13) || CHR(10) ||
'- 1: Lấy theo thời gian kết thúc của y lệnh. Nếu thời gian kết thúc nhỏ hơn thời gian y lệnh thì lấy theo thời gian y lệnh'|| CHR(13) || CHR(10) ||
'- 2: Lấy theo thời gian kết thúc của y lệnh. Nếu y lệnh chưa hoàn thành thì ngày kết quả để trống (Áp dụng với tất cả y lệnh)'
WHERE KEY = 'XML.EXPORT.4210.XML3.NGAY_KQ_OPTION';