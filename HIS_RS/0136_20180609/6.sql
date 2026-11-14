--QUAN TRỌNG: CHẠY TAY TỪNG CÂU LỆNH VÀ ĐỌC KỸ COMMENT

--Mục tiêu là đổi tên cột ICD_ID tuy nhiên có thể sẽ không đổi được vì vướng lỗi cột vir hệ thống của Oracle
--Trong trường hợp này buộc phải chạy script 7.sql để tạo lại bảng treatment
--Db test đã bị lỗi khi đổi tên trường ICD_ID và phải chạy script 7.sql
--Trường hợp nếu db của bạn may mắn không bị lỗi và đổi tên được thành công các cột ICD thì bạn không cần chạy script 7.sql nữa
--Lưu ý trong script 7.sql ở đoạn cuối cùng có lại các câu lệnh đổi tên cột ICD
--Thì ta căn cứ theo tình hình thực tiễn các cột nào đã đổi thành công từ script 6.sql rồi thì không cần đổi lại nữa.


--chạy lệnh này đầu tiên. Nếu bị lỗi thì chuyển sang chạy script 7.sql luôn
--Lưu ý: script 7.sql là script chạy trên server test khi câu lệnh dưới đây thất bại
--Nên các trường IN_ICD_ID & TRANSFER_IN_ICD_ID vẫn xuất hiện nguyên bản trong các script đó
--Nếu câu lệnh sau thất bại, thì chuyển ngay sang script 7.sql và không cần quan tâm đoạn phía dưới nữa
ALTER TABLE HIS_TREATMENT RENAME COLUMN ICD_ID TO ICD_ID__DELETE; 





--Đoạn này không cần quan tâm (không chạy) nếu câu lệnh alter bên trên thất bại
--Nếu 1 trong 2 lệnh dưới đây thất bại thì gọi khoakn để được hỗ trợ
--@khoa: rename tên các cột (3 cột) _ICD_ID__DELETE trong script 7.sql cho các cột đã đổi tên thành công
ALTER TABLE HIS_TREATMENT RENAME COLUMN IN_ICD_ID TO IN_ICD_ID__DELETE;
ALTER TABLE HIS_TREATMENT RENAME COLUMN TRANSFER_IN_ICD_ID TO TRANSFER_IN_ICD_ID__DELETE;
