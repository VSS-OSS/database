UPDATE HIS_EINVOICE_TYPE SET DESCRIPTION = '<Địa chỉ webservice>|<Phiên bản>' || CHR(13) || CHR(10) ||
'Phiên bản điền giá trị 1 để kết nối theo phiên bản 1(địa chỉ cũ)' || CHR(13) || CHR(10) ||
'Phiên bản điền giá trị 2 để kết nối theo phiên bản 2(địa chỉ mới)' || CHR(13) || CHR(10) ||
'VD: https://demo-sinvoice.viettel.vn:8443|1'
WHERE ID = 2;
COMMIT;