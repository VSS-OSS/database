INSERT INTO EMR_CONFIG (KEY, DESCRIPTION, MODULE_LINKS ) SELECT 
'EMR.EMR_TREATMENT.APPROVE_SIGN.SIGNATURE_APPEARANCE_OPTION',
'Cấu hình tùy chỉnh các tham số vùng hiển thị chữ ký. Vd: p:5|f:7|w:100|h:40. Trong đó'  || CHR(13) || CHR(10) || 
'- p:5 với 5 là tỉ lệ kích thước text 70% x ảnh 30%. Có các loại tỉ lệ kích thước ảnh và text như sau:' || CHR(13) || CHR(10) ||
'     x100 = 0 ==> ảnh và text trong cùng 1 ô, ảnh ở trên text ở dưới' || CHR(13) || CHR(10) ||
'     x50x50 = 1, ==> ảnh 50% - text 50% ảnh trước text' || CHR(13) || CHR(10) ||
'     x40x60 = 2, ==> ảnh 40% - text 60% ảnh trước text' || CHR(13) || CHR(10) ||
'     x60x40 = 3, ==> text 60% - ảnh 40% ảnh sau text' || CHR(13) || CHR(10) ||
'     x30x70 = 4, ==> ảnh 30% - text 70% ảnh trước text' || CHR(13) || CHR(10) ||
'     x70x30 = 5, ==> text 70% - ảnh 30% ảnh sau text' || CHR(13) || CHR(10) ||
'     x25x75 = 6, ==> ảnh 25% - text 75% ảnh trước text' || CHR(13) || CHR(10) ||
'     x75x25 = 7, ==> text 75% - ảnh 25% ảnh sau text' || CHR(13) || CHR(10) ||
'- f:7 với 7 là cỡ chữ của chữ ký' || CHR(13) || CHR(10) ||
'- w:100 với 100 là chiều dài vùng hiển thị chữ ký' || CHR(13) || CHR(10) ||
'- h:40 với 40 là chiều cao vùng hiển thị chữ ký',
'EMR.Desktop.Plugins.EmrTreatmentList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.EMR_TREATMENT.APPROVE_SIGN.SIGNATURE_APPEARANCE_OPTION');