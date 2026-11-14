INSERT INTO HIS_CONFIG (DEFAULT_VALUE, KEY) VALUES ('15','EXE.WAITING_SCREEN.TIMER_FOR_SET_DATA_TO_GRID_PATIENT'); --insert nếu chưa tồn tại
UPDATE HIS_CONFIG SET DEFAULT_VALUE = '15' WHERE KEY = 'EXE.WAITING_SCREEN.TIMER_FOR_SET_DATA_TO_GRID_PATIENT';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.IN_CODE_GENERATE_OPTION', '1', 'Lựa chọn chế độ sinh số vào viện. 1: Sinh khi tiếp nhận nhập viện (khi xác lập đối tượng điều trị). 2: Sinh ngay khi yêu cầu nhập viện lúc xử trí khám');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.IN_CODE_FORMAT_OPTION', '1', 'Lựa chọn định dạng số vào viện. 1: Sinh theo định dạng TTTTT/YY (trong đó, TTTTT: số thứ tự tự tăng. YY: 2 chữ số cuối của năm). 2: Sinh theo định dạng TTTTT/KK/DD/YY (trong đó, TTTTT: số thứ tự tự tăng, KK: mã khoa mà BN nhập vào, DD: mã diện điều trị yêu cầu BN nhập viện, YY: 2 chữ số cuối của năm');
