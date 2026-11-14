UPDATE HIS_EINVOICE_TYPE SET
DESCRIPTION = '<Địa chỉ webservice>|<mã đơn vị>|<phát hành và hiển thị>' || CHR(13) || CHR(10) ||
'<phát hành và hiển thị>: Giá trị 1 phát hành hóa đơn và hiển thị hóa đơn trên phần mềm.' || CHR(13) || CHR(10) ||
'VD: https://hoadon.minvoice.com.vn/|VP|1'
WHERE EINVOICE_TYPE_CODE = '08';
COMMIT;