UPDATE HIS_EINVOICE_TYPE SET DESCRIPTION = '<Địa chỉ webservice>|<Phiên bản>|<Lập hóa đơn nháp>'|| CHR(13) || CHR(10) ||
'Phiên bản: Giá trị 1 để kết nối theo bản 1(địa chỉ cũ - TT32); Giá trị 2 để kết nối theo bản 2(địa chỉ mới TT78)' || CHR(13) || CHR(10) ||
'Lập hóa đơn nháp: Giá trị 1 phát hành hóa đơn nháp. Lưu ý: khi phát hành hóa đơn nháp sẽ không phát hành, in, hủy hóa đơn trên hệ thống HIS được.' || CHR(13) || CHR(10) ||
'VD: https://demo-sinvoice.viettel.vn:8443|1|0'
WHERE EINVOICE_TYPE_NAME = 'VIETEL';
COMMIT;