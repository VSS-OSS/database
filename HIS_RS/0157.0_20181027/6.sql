--chạy từng lệnh: sửa lỗi dữ liệu không có out_date 
select count(1) from his_treatment where out_time is not null and out_date is null order by id desc; --số lượng bản ghi bị lỗi: 
update his_treatment set out_date = out_time - mod(out_time, 1000000) where out_time is not null and out_date is null; --update sửa lỗi