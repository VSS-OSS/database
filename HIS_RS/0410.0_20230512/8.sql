UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình hệ thống đối với bệnh nhân có Giường ban ngày (Nhóm 14) nằm ghép thì tính lại thành tiền (THANH_TIEN)'  || CHR(13) || CHR(10) ||
'- 1: Tính theo công thức THANH_TIEN = SO_LUONG * DON_GIA * TYLE/100, T_BHTT = THANH_TIEN * MUC_HUONG * TYLE/100, T_BNCCT = THANH_TIEN * TYLE/100 - T_BHTT'  || CHR(13) || CHR(10) ||
'- 2: Tính theo công thức THANH_TIEN = SO_LUONG * DON_GIA * TYLE/100, T_BHTT = THANH_TIEN * MUC_HUONG, T_BNCCT = THANH_TIEN - T_BHTT'  || CHR(13) || CHR(10) ||
'Khác 1: Tính theo công thức THANH_TIEN = SO_LUONG * DON_GIA, T_BHTT = THANH_TIEN * MUC_HUONG * TYLE/100, T_BNCCT = THANH_TIEN * TYLE/100 - T_BHTT'
WHERE KEY = 'XML.EXPORT.4210.GIUONG_GHEP_OPTION';
COMMIT;