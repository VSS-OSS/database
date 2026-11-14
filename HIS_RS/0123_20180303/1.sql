UPDATE HIS_CONFIG SET DEFAULT_VALUE = '02' WHERE KEY = 'MOS.HIS_TREATMENT_RESULT.TREATMENT_RESULT_CODE.DEFAULT_OF_EXAM';
UPDATE HIS_CONFIG SET DEFAULT_VALUE = '02' WHERE KEY = 'MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.HOSPITAL_FEE';
UPDATE HIS_CONFIG SET DESCRIPTION = '1: Ưu tiên "nhập trước xuất trước" rồi sau đó mới đến hết "HSD trước thì xuất trước";  2: Ưu tiên theo "hết HSD trước xuất trước", sau đó mới đến "nhập trước xuất trước"',
DEFAULT_VALUE = 1
WHERE KEY = 'MOS.HIS_MEDI_STOCK.EXPORT_OPTION';
UPDATE HIS_CONFIG SET DESCRIPTION = 'Lựa chọn cách tính giá tiền chênh lệch của công khám thứ hai. 
0: số tiền BN phải trả = (Giá dịch vụ - Số tiền BHYT chi trả). 
1: Số tiền chênh lệch của công khám A khi khám lần hai tính bằng chênh lệch của công khám đó khi khám lần một.
2: Số tiền chênh lệch của công khám A khi khám lần hai tính bằng chênh lệch của công khám đầu tiên (có thể không phải là công khám A) khi khám lần một.',
DEFAULT_VALUE = 1
WHERE KEY = 'MOS.BHYT.CALC_2TH_EXAM_DIFF_PRICE_OPTION';
UPDATE HIS_CONFIG SET DESCRIPTION = 'Lựa chọn hệ thống LIS để tích hợp.
1: Hệ thống LIS nội bộ.
2: Hệ thống LIS của Roche kết nối qua TCP/IP
3: Hệ thống LIS của Roche nết nối qua file
4: Hệ thống LIS của Labconn',
DEFAULT_VALUE = '0'
WHERE KEY = 'MOS.LIS.INTEGRATE_OPTION';
UPDATE HIS_CONFIG SET DESCRIPTION = 'Cho phép lưu nhiều hồ sơ điều trị trong ngày hay không với bệnh nhân BHYT
1: Cho phép.
2: Chỉ cho phép với bệnh nhân cấp cứu.
3: Một bệnh nhân được phép tạo nhiều hồ sơ điều trị nếu không có 2 hồ sơ điều trị BHYT. 
4: Không cho phép.',
DEFAULT_VALUE = '2'
WHERE KEY = 'MOS.TREATMENT.MANY_TREATMENT_PER_DAY_OPTION';
UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình định dạng sinh mã lưu trữ.
1:  Mã lưu trữ có dạng: XXXXXX/YY. Trong đó: X: số tự tăng; Y: 2 chữ số cuối của năm
2:  Mã lưu trữ có dạng PYYXXXXXX. Trong đó: P: mã đối tượng bệnh nhân; Y: 2 chữ số cuối của năm; X: số tự tăng',
DEFAULT_VALUE = '1'
WHERE KEY = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION';


