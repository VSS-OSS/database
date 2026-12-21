-- TN-263 (TTYT Cam Khe): khai bao luu tru BN noi tru len he thong Bo Cong an (KBTT).
-- Luu trang thai lan gui cuoi theo ho so dieu tri. MOS (nhanh feature/TN-263-khai-bao-luu-tru) doc/ghi cac cot nay qua api/HisTreatment/UpdateKbttResult.
-- Moi cot mot cau ALTER rieng: cot da co thi bao ORA-01430, bo qua.

ALTER TABLE HIS_TREATMENT
ADD (KBTT_RESULT NUMBER(2));

ALTER TABLE HIS_TREATMENT
ADD (KBTT_TIME NUMBER(14));

ALTER TABLE HIS_TREATMENT
ADD (KBTT_LOGINNAME VARCHAR2(50));

ALTER TABLE HIS_TREATMENT
ADD (KBTT_USERNAME VARCHAR2(100));

ALTER TABLE HIS_TREATMENT
ADD (KBTT_DESC VARCHAR2(4000));

COMMENT ON COLUMN HIS_TREATMENT.KBTT_RESULT IS 'Trang thai khai bao luu tru len Bo Cong an: null=chua gui, 1=thanh cong, 2=loi';
COMMENT ON COLUMN HIS_TREATMENT.KBTT_TIME IS 'Thoi gian gui khai bao luu tru lan cuoi (yyyyMMddHHmmss)';
COMMENT ON COLUMN HIS_TREATMENT.KBTT_LOGINNAME IS 'Tai khoan nguoi gui khai bao luu tru lan cuoi';
COMMENT ON COLUMN HIS_TREATMENT.KBTT_USERNAME IS 'Ten nguoi gui khai bao luu tru lan cuoi';
COMMENT ON COLUMN HIS_TREATMENT.KBTT_DESC IS 'Ly do loi khai bao luu tru (tu kiem tra truoc khi gui hoac thong bao Bo Cong an tra ve), chi co khi loi';