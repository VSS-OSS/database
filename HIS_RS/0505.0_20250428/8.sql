UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình định dạng sinh mã lưu trữ.'|| CHR(13) || CHR(10) ||
'1: Mã lưu trữ có dạng: XXXXXX/YY. Trong đó: X: số tự tăng; Y: 2 chữ số cuối của năm. Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác (dải số lưu trữ sẽ không liên tục).' || CHR(13) || CHR(10) ||
'2: Mã lưu trữ có dạng PYYXXXXXX. Trong đó: P: mã đối tượng bệnh nhân; Y: 2 chữ số cuối của năm; X: số tự tăng.' || CHR(13) || CHR(10) ||
'3: Mã lưu trữ có dạng KKKKKTTTTT/YY. trong đó:' || CHR(13) || CHR(10) ||
'KKKKK: Mã khoa kết thúc điều trị (Tối đa 5 kí tự).' || CHR(13) || CHR(10) ||
'TTTTT: Thứ tự lưu trữ của hồ sơ đó của khoa(Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ).' || CHR(13) || CHR(10) ||
'YY: Năm lưu trữ.' || CHR(13) || CHR(10) ||
'4: Mã lưu trữ có dạng KKKKKTTTTT/YY. trong đó:' || CHR(13) || CHR(10) ||
'KKKKK: Mã kho lưu trữ (Tối đa 5 kí tự).' || CHR(13) || CHR(10) ||
'TTTTT: Thứ tự lưu trữ của hồ sơ đó của kho (Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ).' || CHR(13) || CHR(10) ||
'YY: Năm lưu trữ.' || CHR(13) || CHR(10) ||
'5: Mã lưu trữ có dạng KKKKK/TTTTT/YY. trong đó:' || CHR(13) || CHR(10) ||
'KKKKK: Mã kho lưu trữ (Tối đa 5 kí tự).' || CHR(13) || CHR(10) ||
'TTTTT: Thứ tự lưu trữ của hồ sơ đó của kho (Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ).' || CHR(13) || CHR(10) ||
'YY: Năm lưu trữ.' || CHR(13) || CHR(10) ||
'Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới' || CHR(13) || CHR(10) ||
'6: Mã lưu trữ có dạng KKKKKYY-TTTT. trong đó:' || CHR(13) || CHR(10) ||
'KKKKK: Mã kho lưu trữ (Tối đa 5 kí tự).' || CHR(13) || CHR(10) ||
'TTTT: Thứ tự lưu trữ của hồ sơ đó của kho. Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác (dải số lưu trữ sẽ không liên tục).' || CHR(13) || CHR(10) ||
'YY: Năm lưu trữ.' || CHR(13) || CHR(10) ||
'Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới' || CHR(13) || CHR(10) ||
'7: Mã lưu trữ có dạng KKKKK/TTTTTT/YY. trong đó:' || CHR(13) || CHR(10) ||
'TTTTTT: Thứ tự lưu trữ của hồ sơ đó của kho (Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ) (tương tự như option 5, nhưng số sẽ có 6 kí tự thay vì 5 kí tự như option 5)' || CHR(13) || CHR(10) ||
'YY: Năm lưu trữ.' || CHR(13) || CHR(10) ||
'Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới' || CHR(13) || CHR(10) ||
'8: Mã lưu trữ có dạng TTTTT/KKKKK/TM/YY. trong đó:' || CHR(13) || CHR(10) ||
'TTTTT: Thứ tự lưu trữ của hồ sơ đó của khoa(Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ).' || CHR(13) || CHR(10) ||
'KKKKK: Mã khoa kết thúc điều trị.' || CHR(13) || CHR(10) ||
'TMM: là định dạng T + tháng lưu trữ' || CHR(13) || CHR(10) ||
'YY: là năm lưu trữ'
WHERE KEY = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION';
COMMIT;