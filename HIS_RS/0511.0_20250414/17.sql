UPDATE HIS_CONFIG SET DESCRIPTION = 'Lựa chọn định dạng số vào viện.'  || CHR(13) || CHR(10) ||
'- 1: Sinh theo định dạng TTTTT/YY (trong đó, TTTTT: số thứ tự tự tăng. YY: 2 chữ số cuối của năm).' || CHR(13) || CHR(10) ||
'- 2: Sinh theo định dạng TTTTT/KK/DD/YY (trong đó, TTTTT: số thứ tự tự tăng, KK: mã khoa mà BN nhập vào, DD: mã diện điều trị yêu cầu BN nhập viện, YY: 2 chữ số cuối của năm.' || CHR(13) || CHR(10) ||
'- 3: Sinh theo định dạng TTTTT/KK/DD/YY (trong đó, TTTTT: số thứ tự tự tăng, KK: mã BHYT của khoa mà BN nhập vào, DD: mã diện điều trị yêu cầu BN nhập viện, YY: 2 chữ số cuối của năm.' || CHR(13) || CHR(10) ||
'- 4: Sinh theo định dạng TTTTT/DD/YY (trong đó, TTTTT: số thứ tự tự tăng, DD: mã diện điều trị yêu cầu BN nhập viện, YY: 2 chữ số cuối của năm.(số thứ tự có thể tăng từ vị trí bất kỳ không phụ thuộc vào cấu hình MOS.HIS_TREATMENT.IN_CODE_GENERATE_TYPE_OPTION)'
WHERE KEY  = 'MOS.HIS_TREATMENT.IN_CODE_FORMAT_OPTION';
COMMIT; 