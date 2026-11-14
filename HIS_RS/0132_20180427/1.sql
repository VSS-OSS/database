INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_SERVICE_REQ.ALLOW_SUB_EXAM_CHANGE_DEPARTMENT', NULL, '0', '1: Cho phép khám phụ được phép chuyển khoa. 0: Không cho phép');

--khoakn
drop package "HIS_RS"."PKG_INSERT_SERVICE_REQ";
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.DESKTOP.TREATMENT_FINISH.CHECK_SAME_HEIN','','1','Giá trị =1: Nếu 2 đối tượng điều trị của BN cùng sử dụng 1 thẻ BHYT nhưng mã đkkcbbđ khác nhau hoặc trường hợp đúng tuyến, trái tuyến khác nhau (hoặc cùng là đúng tuyến nhưng lý do đúng tuyến khác nhau : GT,HK,CC) thì cảnh báo: Bệnh nhân có thông tin BHYT chưa đúng, cần kiểm tra lại.
Nếu bn dùng 2 thẻ bhyt có số thẻ khác nhau thì không cần kiểm tra.
Không cho phép kết thúc điều trị cho đến khi sửa lại các thông tin đúng.');