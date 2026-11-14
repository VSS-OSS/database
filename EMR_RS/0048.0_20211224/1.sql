INSERT INTO EMR_CONFIG (KEY, DESCRIPTION) VALUES ('EMR.EMR_TREATMENT.BLOCK_WHEN_STORED',
'Cấu hình nếu hồ sơ đã lưu trữ (có số lưu trữ STORE_CODE và thời gian lưu trữ STORE_TIME) thì không cho tạo văn bản, ký văn bản, hủy văn bản.' || CHR(13) || CHR(10) ||
'1: chặn' || CHR(13) || CHR(10) ||
'Khác 1: không chặn');

commit;