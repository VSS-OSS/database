ALTER TABLE HIS_SERE_SERV_EXT 
ADD (IS_BED_AMOUNT_MANUAL NUMBER(2) );

ALTER TABLE HIS_SERE_SERV_EXT 
ADD (BED_CALC_NOTE VARCHAR2(2000) );

ALTER TABLE HIS_SERE_SERV_EXT 
ADD (IS_AUTO_BED_FEE_EXAM NUMBER(2) );

COMMENT ON COLUMN HIS_SERE_SERV_EXT.IS_BED_AMOUNT_MANUAL IS 'Dau sua tay: 1 = so luong do nguoi dung sua, bo phan bo khong thay doi; null = tu dong. Chi ghi 1 khi sua tay; khi bo sua tay ghi null (khong ghi 0)';

COMMENT ON COLUMN HIS_SERE_SERV_EXT.BED_CALC_NOTE IS 'Dien giai cach tinh cua dong giuong o lan phan bo gan nhat (quy tac ap dung, canh bao). Khong chua thong tin dinh danh benh nhan. Ghi de moi lan phan bo; vuot do dai thi cat phan cuoi';

COMMENT ON COLUMN HIS_SERE_SERV_EXT.IS_AUTO_BED_FEE_EXAM IS 'Dau cong kham do he thong tu ke thay tien giuong (R6/R7): 1 = dong cong kham nay do bo phan bo tao, duoc xet lai / xoa khi mo lai ho so; null = cong kham do nguoi dung chi dinh, he thong khong dung toi';
