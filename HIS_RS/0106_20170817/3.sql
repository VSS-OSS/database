--chạy tay các câu lệnh sau nhằm xử lý dữ liệu bảng treatment_log sau khi drop bảng medi_record;

--kiểm tra id tương ứng với "Bệnh án" trong bảng his_treatment_log_type
select TREATMENT_LOG_TYPE_NAME from his_treatment_log_type where id = 3; --3 là giá trị gốc tuy nhiên có thể bị thay đổi ở viện
--nếu kq trả về không phải "Bệnh án" thì kiểm tra xem ID của "Bệnh án" là bao nhiêu và update vào các câu lệnh có đánh dấu (***) ở dưới, thay thế cho trường giá trị = 3

delete from his_treatment_log where TREATMENT_LOG_TYPE_ID = 3; --(***)
delete from his_treatment_log_type where id = 3; --(***)

--nếu xóa thành công thì 
commit;