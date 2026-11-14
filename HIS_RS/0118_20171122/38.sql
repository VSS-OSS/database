--chay tay: xử lý bảng lý do xuất khác & xóa các bảng xuất mất mát, hao phí đông y, thanh lý

--Kiểm tra dữ liệu bảng HIS_EXP_MEST_REASON
select * from HIS_EXP_MEST_REASON;
--Nếu đã có dữ liệu tìm cách đồng nhất với bảng danh mục HIS_EXP_MEST_REASON chuẩn về mặt ID
--tức là chúng ta sẽ có 1 danh mục lý do xuất (dùng cho xuất khác) với các id 1,2,3,4... quan trọng
--trường hợp bảng này trên đb đã đang đc sử dụng thì tìm cáhc update cho id trùng nhau
--ở viện Tim có 1 loại xuất là "Kiểm kê" id 21 mình cứ kệ để đó, cứ insert cho đủ 4 loại trong danh mục chuẩn là đc
/*
nôm na là mình thay đổi lại danh mục các loại xuất, nhập
có thêm các loại xuất mới
cũng như bỏ bớt 1 số loại xuất cũ
trước đây mình có xuất hao phí, thanh lý, mất mát...
giờ những cái này gộp về xuất khác
để phân biệt thì ta dùng danh mục lý do xuất (exp_mest_reason)
ta cần đảm bảo các id 1, 2, 3, 4 là đúng theo chuẩn danh mục
vì liên quan đến các câu update tiếp theo cũng như về sau này nữa
ở viện tim thì ai đó thêm vào 1 reason là "Kiểm kê" có id = 21 (may quá ko trùng vs 1,2,3,4) thì ta kệ nó
anh chỉ update lại tên của id = 1 về Hỏng hủy cho đúng vs danh mục chuẩn
*/

REM INSERTING into HIS_RS.HIS_EXP_MEST_REASON
SET DEFINE OFF;
Insert into HIS_RS.HIS_EXP_MEST_REASON (ID,CREATE_TIME,MODIFY_TIME,CREATOR,MODIFIER,APP_CREATOR,APP_MODIFIER,IS_ACTIVE,IS_DELETE,GROUP_CODE,EXP_MEST_REASON_CODE,EXP_MEST_REASON_NAME) values (1,20170812080012,20171106111956,null,null,null,null,1,0,null,'01','Hỏng hủy');
Insert into HIS_RS.HIS_EXP_MEST_REASON (ID,CREATE_TIME,MODIFY_TIME,CREATOR,MODIFIER,APP_CREATOR,APP_MODIFIER,IS_ACTIVE,IS_DELETE,GROUP_CODE,EXP_MEST_REASON_CODE,EXP_MEST_REASON_NAME) values (2,20171106111956,20171106112002,null,null,null,null,1,0,null,'02','Hao phí đông y');
Insert into HIS_RS.HIS_EXP_MEST_REASON (ID,CREATE_TIME,MODIFY_TIME,CREATOR,MODIFIER,APP_CREATOR,APP_MODIFIER,IS_ACTIVE,IS_DELETE,GROUP_CODE,EXP_MEST_REASON_CODE,EXP_MEST_REASON_NAME) values (3,20171106111956,20171106112002,null,null,null,null,1,0,null,'03','Thanh lý');
Insert into HIS_RS.HIS_EXP_MEST_REASON (ID,CREATE_TIME,MODIFY_TIME,CREATOR,MODIFIER,APP_CREATOR,APP_MODIFIER,IS_ACTIVE,IS_DELETE,GROUP_CODE,EXP_MEST_REASON_CODE,EXP_MEST_REASON_NAME) values (4,20171106111956,20171106112002,null,null,null,null,1,0,null,'04','Mất mát');

SELECT HIS_EXP_MEST_REASON_SEQ.NEXTVAL FROM DUAL;
SELECT HIS_EXP_MEST_REASON_SEQ.NEXTVAL FROM DUAL;
SELECT HIS_EXP_MEST_REASON_SEQ.NEXTVAL FROM DUAL;
SELECT HIS_EXP_MEST_REASON_SEQ.NEXTVAL FROM DUAL;


UPDATE HIS_EXP_MEST SET EXP_MEST_TYPE_ID = 10,EXP_MEST_REASON_ID = 2 WHERE EXP_MEST_TYPE_ID = 5;--UPDATE DỮ LIỆU XUẤT HAO PHÍ ĐÔNG Y
UPDATE HIS_EXP_MEST SET EXP_MEST_TYPE_ID = 10,EXP_MEST_REASON_ID = 4 WHERE EXP_MEST_TYPE_ID = 6;--UPDATE DỮ LIỆU XUẤT MẤT MÁT
UPDATE HIS_EXP_MEST SET EXP_MEST_TYPE_ID = 10,EXP_MEST_REASON_ID = 3 WHERE EXP_MEST_TYPE_ID = 9;--UPDATE DỮ LIỆU XUẤT THANH LÝ

--kiem tra so lieu
select count(1) from his_exp_mest where EXP_MEST_TYPE_ID in (5,6,9); -- phai = 0. Neu = 0 thi thuc hien drop 3 bang chi tiet

drop table his_liqu_exp_mest;
drop sequence his_liqu_exp_mest_seq;

drop table his_expe_exp_mest;
drop sequence his_expe_exp_mest_seq;

drop table his_lost_exp_mest;
drop sequence his_lost_exp_mest_seq;

DELETE FROM HIS_EXP_MEST_TYPE WHERE ID IN (5,6,9);

--KIEM TRA TRUOC KHI UPDATE TEN LOAI XUAT
SELECT * FROM HIS_EXP_MEST_TYPE;
UPDATE HIS_EXP_MEST_TYPE SET EXP_MEST_TYPE_NAME = 'Hao phí khoa phòng' WHERE ID = 2;
UPDATE HIS_EXP_MEST_TYPE SET EXP_MEST_TYPE_NAME = 'Phiếu lĩnh nội trú' WHERE ID = 7;
UPDATE HIS_EXP_MEST_TYPE SET EXP_MEST_TYPE_NAME = 'Trả nhà cung cấp' WHERE ID = 4;
UPDATE HIS_EXP_MEST_TYPE SET EXP_MEST_TYPE_NAME = 'Đơn bệnh nhân' WHERE ID = 1;
UPDATE HIS_EXP_MEST_TYPE SET EXP_MEST_TYPE_NAME = 'Chuyển kho' WHERE ID = 3;
UPDATE HIS_EXP_MEST_TYPE SET EXP_MEST_TYPE_NAME = 'Bán (nhà thuốc)' WHERE ID = 8;
UPDATE HIS_EXP_MEST_TYPE SET EXP_MEST_TYPE_NAME = 'Khác' WHERE ID = 10;

--Kiem tra lai truoc khi update ten loai nhap
SELECT * FROM HIS_IMP_MEST_TYPE;
SELECT * FROM HIS_IMP_MEST WHERE IMP_MEST_TYPE_ID = 8;
--DELETE FROM HIS_IMP_MEST_TYPE_USER WHERE IMP_MEST_TYPE_ID = 8; --XOA TRONG TRUONG HOP BI CONSTRAINT
DELETE FROM HIS_IMP_MEST_TYPE WHERE ID = 8;
UPDATE HIS_IMP_MEST_TYPE SET IMP_MEST_TYPE_NAME = 'Chuyển kho' WHERE ID = 1;
UPDATE HIS_IMP_MEST_TYPE SET IMP_MEST_TYPE_NAME = 'Nhà cung cấp' WHERE ID = 2;
UPDATE HIS_IMP_MEST_TYPE SET IMP_MEST_TYPE_NAME = 'Thu hồi' WHERE ID = 3;
UPDATE HIS_IMP_MEST_TYPE SET IMP_MEST_TYPE_NAME = 'Tổng hợp bệnh nhân trả' WHERE ID = 4;
UPDATE HIS_IMP_MEST_TYPE SET IMP_MEST_TYPE_NAME = 'Kiểm kê' WHERE ID = 5;
UPDATE HIS_IMP_MEST_TYPE SET IMP_MEST_TYPE_NAME = 'Đầu kỳ' WHERE ID = 6;
UPDATE HIS_IMP_MEST_TYPE SET IMP_MEST_TYPE_NAME = 'Khác' WHERE ID = 7;

