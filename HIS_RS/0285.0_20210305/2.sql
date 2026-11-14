INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.AssignPrescription.WarningWhenNotFinishingIncaseOfOutPatient','0','Tùy chọn hiển thị gợi ý kết thúc điều trị khi kê đơn phòng khám'|| CHR(13) || CHR(10) || 
'1 - Khi người dùng "Lưu" đơn phòng khám, nếu chưa nhập thông tin kết thúc điều trị thì hiển thị thông báo "Bạn có muốn nhập thông tin kết thúc điều trị hay không"'|| CHR(13) || CHR(10) || 
'0 - Không xử lý thông báo','HIS.Desktop.Plugins.AssignPrescription');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.PACS.PROCESS_DESCRIPTION',null,'Cấu hình khai báo thông tin các chuỗi ký tự phân biệt nội dung mô tả, ghi chú, kết luận trên nội dung kết quả từ hệ thống PACS.'|| CHR(13) || CHR(10) || 
'Cấu trúc giá trị: {"MO_TA":{"BAT_DAU":"","KET_THUC":""},"GHI_CHU":{"BAT_DAU":"","KET_THUC":""},"KET_LUAN":{"BAT_DAU":"","KET_THUC":""}}'|| CHR(13) || CHR(10) || 
'Ví dụ: {"MO_TA":{"BAT_DAU":"<MO_TA>","KET_THUC":"</MO_TA>"},"GHI_CHU":{"BAT_DAU":"","KET_THUC":""},"KET_LUAN":{"BAT_DAU":"KẾT LUẬN","KET_THUC":"."}} ',null);

UPDATE HIS_CONFIG SET DESCRIPTION = ('Cấu hình mã nghề nghiệp hiển thị mặc định ở màn hình "Tiếp đón". '|| CHR(13) || CHR(10) || CHR(13) || CHR(10) ||  
'(Vào chức năng danh mục "Nghề nghiệp" để xem các mã nghề nghiệp được khai trên hệ thống)')
 WHERE KEY = 'EXE.HIS_CAREER_CODE__BASE';

commit;