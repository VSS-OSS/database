INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES('MOS.HIS_TREATMENT.STORE_CODE_SEED_TIME_OPTION', '1', 'Tùy chọn cấu hình thời gian để sinh mã lưu trữ: 1: Theo thời gian lưu trữ. 2: Theo thời gian ra viện');

UPDATE HIS_CONFIG 
SET DESCRIPTION = 'Cấu hình định dạng sinh mã lưu trữ.
1: Mã lưu trữ có dạng: XXXXXX/YY. Trong đó: X: số tự tăng; Y: 2 chữ số cuối của năm.
2: Mã lưu trữ có dạng PYYXXXXXX. Trong đó: P: mã đối tượng bệnh nhân; Y: 2 chữ số cuối của năm; X: số tự tăng.
3: Mã lưu trữ có dạng KKKKKTTTTT/YY. trong đó:
KKKKK: Mã khoa kết thúc điều trị ( Tối đa 5 kí tự).
TTTTT: Thứ tự lưu trữ của hồ sơ đó của khoa(Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ).
YY: Năm lưu trữ.
4: Mã lưu trữ có dạng KKKKKTTTTT/YY. trong đó:
KKKKK: Mã kho lưu trữ ( Tối đa 5 kí tự).
TTTTT: Thứ tự lưu trữ của hồ sơ đó của kho (Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ).
YY: Năm lưu trữ.'
WHERE KEY = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION';

update his_patient set person_code = null where person_code is not null; --cho chắc ăn vì có lệnh alter script tiếp theo