--vá lỗi dữ liệu thiếu constraint
update his_exp_mest set finish_time = modify_time where exp_mest_stt_id = 5 and finish_time is null;

--Neu chay lenh nay ma thong bao la constraint da ton tai thi bo qua
ALTER TABLE "HIS_RS"."HIS_EXP_MEST" ADD CONSTRAINT "HIS_EXP_MEST_CHK19" CHECK (CASE WHEN EXP_MEST_STT_ID = 5 THEN FINISH_TIME ELSE 1 END IS NOT NULL) ENABLE;
--nếu bị lỗi thì báo khoakn xử lý