INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.TreatmentFinish.SetDefaultTreatmentEndType','0','Giá trị loại ra viện: khi kết thúc điều trị tại màn hình hồ sơ điều trị '  || CHR(13) || CHR(10) ||
'- Giá trị 0 hoặc không khai báo: mặc định để trống ' || CHR(13) || CHR(10) ||
'- Giá trị 1: mặc định là  ra viện','HIS.Desktop.Plugins.TreatmentFinish');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Lựa chọn định dạng số vào viện.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Sinh theo định dạng TTTTT/YY (trong đó, TTTTT: số thứ tự tự tăng. YY: 2 chữ số cuối của năm).' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 2: Sinh theo định dạng TTTTT/KK/DD/YY (trong đó, TTTTT: số thứ tự tự tăng, KK: mã khoa mà BN nhập vào, DD: mã diện điều trị yêu cầu BN nhập viện, YY: 2 chữ số cuối của năm' 
WHERE KEY = 'MOS.HIS_TREATMENT.IN_CODE_FORMAT_OPTION';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Lựa chọn chế độ sinh số vào viện.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Sinh khi tiếp nhận nhập viện (khi xác lập đối tượng điều trị).' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 2: Sinh ngay khi yêu cầu nhập viện lúc xử trí khám' 
WHERE KEY = 'MOS.HIS_TREATMENT.IN_CODE_GENERATE_OPTION';

COMMIT;


  