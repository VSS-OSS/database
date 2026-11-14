INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.ServiceReq.PrintEstimateWaitingTime', '0',
'Tuy chon in "Thoi gian du kien den luot kham" (phut) len phieu kham (mau Mps000001)' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Tinh va dua thoi gian cho du kien len phieu kham.' || CHR(13) || CHR(10) ||
'     Thoi gian du kien den luot kham (phut) = Thoi gian du kien cua dich vu kham (Dich vu ky thuat)' || CHR(13) || CHR(10) ||
'     x So y lenh kham chua xu ly dung truoc benh nhan (cung phong, cung ngay, STT nho hon).' || CHR(13) || CHR(10) ||
'     Khong con y lenh chua xu ly dung truoc, hoac dich vu kham chua cau hinh thoi gian du kien' || CHR(13) || CHR(10) ||
'     -> khoa in khong co gia tri (bo trong).' || CHR(13) || CHR(10) ||
'- Khac 1: Khong xu ly', '01363', 'HIS.Desktop.Plugins.RegisterV3'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.ServiceReq.PrintEstimateWaitingTime');

COMMIT;