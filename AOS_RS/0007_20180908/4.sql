--Quan trọng: chạy tay theo hướng dẫn
--Copy dữ liệu chủ thẻ từ COS sang bảng tài khoản AOS

--1. Grant quyền select bảng COS_PEOPLE cho account AOS
--Chạy lệnh này bằng account cos_rs
GRANT SELECT ON COS_PEOPLE TO AOS_RS;
--Kiểm tra: chạy lệnh sau bằng account aos_rs nếu không bị lỗi là ok, chạy tiếp bước 2. Nếu bị lỗi thì báo khoakn xử lý
SELECT COUNT(1) FROM COS_RS.COS_PEOPLE;

--2. Update cho aos_account, sử dụng gender_id làm căn cứ đã copy hay chưa vì trường này bắt buộc bên cos_people
UPDATE AOS_ACCOUNT A SET 
A.GENDER_ID = (SELECT B.GENDER_ID FROM COS_RS.COS_PEOPLE B WHERE B.PEOPLE_CODE = A.PEOPLE_CODE),
A.EMAIL = (SELECT B.EMAIL FROM COS_RS.COS_PEOPLE B WHERE B.PEOPLE_CODE = A.PEOPLE_CODE),
A.PHONE = (SELECT B.PHONE FROM COS_RS.COS_PEOPLE B WHERE B.PEOPLE_CODE = A.PEOPLE_CODE),
A.CMND_DATE = (SELECT B.CMND_DATE FROM COS_RS.COS_PEOPLE B WHERE B.PEOPLE_CODE = A.PEOPLE_CODE),
A.CMND_PLACE = (SELECT B.CMND_PLACE FROM COS_RS.COS_PEOPLE B WHERE B.PEOPLE_CODE = A.PEOPLE_CODE),
A.ADDRESS = (SELECT B.VIR_ADDRESS FROM COS_RS.COS_PEOPLE B WHERE B.PEOPLE_CODE = A.PEOPLE_CODE)
WHERE A.PEOPLE_CODE IS NOT NULL AND A.GENDER_ID IS NULL;
--Kiểm tra
SELECT COUNT(1) FROM AOS_ACCOUNT A WHERE A.PEOPLE_CODE IS NOT NULL AND A.GENDER_ID IS NULL; --Kết quả = 0 là ok, commit. Nếu kết quả # 0 chứng tỏ có tồn tại account nhưng không tồn tại people --> note lại các people_code và gửi email cho dũnglh, khoakn kiểm tra sau (vẫn commit đi tiếp)

--3. Thu hồi quyền đọc dữ liệu (chạy bằng tài khoản COS_RS)
REVOKE SELECT ON COS_PEOPLE FROM AOS_RS;
--Kiểm tra: chạy lệnh sau bằng account aos_rs nếu bị lỗi không tồn tại là ok
SELECT COUNT(1) FROM COS_RS.COS_PEOPLE;