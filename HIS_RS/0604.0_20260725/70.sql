INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_ECDS_SYNC.ECDS_CONNECTION_INFO', '',
'Cấu hình hệ thống khai báo thông tin liên thông Báo cáo ca bệnh truyền nhiễm lên Cổng Giám sát Bệnh truyền nhiễm Quốc gia (ECDS).'|| CHR(13) || CHR(10) ||
'Giá trị khai báo có dạng: ' || CHR(13) || CHR(10) ||
'MaDonVi|MaCoSoDieuTri|Username|Password|MaTinh|BaseUrl|LoginPath|PushPath' || CHR(13) || CHR(10) ||
'Ví dụ: 30045|30045001|bvdakhoa_tichhop|MatKhau@123|01|https://daotao-gs.vadp.gov.vn|/api/fast/v1/auth/login|/api/fast/v1/ca-benh/cap-nhat', '01344',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_ECDS_SYNC.ECDS_CONNECTION_INFO');