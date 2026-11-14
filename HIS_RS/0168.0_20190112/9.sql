--ngocnt
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_HEIN_APPROVAL.AUTO_EXPORT_XML.BHYT_PREFIX_RESTRICT','','Khai báo các đầu mã thẻ BHYT ko cho phép tự động xuất XML, ngăn cách bằng dấu "," ');
update his_config set description = 'Nếu 2 đối tượng điều trị của BN cùng sử dụng 1 thẻ BHYT nhưng mã đkkcbbđ khác nhau hoặc trường hợp đúng tuyến, trái tuyến khác nhau (hoặc cùng là đúng tuyến nhưng lý do đúng tuyến khác nhau : GT,HK,CC)
Giá trị = 1 : cảnh báo: Bệnh nhân có thông tin BHYT chưa đúng, cần kiểm tra lại.
Nếu bn dùng 2 thẻ bhyt có số thẻ khác nhau thì không cần kiểm tra.
Không cho phép kết thúc điều trị cho đến khi sửa lại các thông tin đúng.
Giá trị = 2 : Cảnh báo và cho phép chọn có kết thúc điều trị hay không
Giá trị khác : Không cảnh báo và cũng không chặn kết thúc điều trị' where key = 'HIS.DESKTOP.TREATMENT_FINISH.CHECK_SAME_HEIN';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.AssignService.AutoFilterRow','0','Tự động tìm kiếm khi nhập từ khóa trên grid (mã dịch vụ, tên dịch vụ) hay phải nhấp Enter mới tìm.
1: Nhấp Enter mới tìm
0: Tự động tìm.');