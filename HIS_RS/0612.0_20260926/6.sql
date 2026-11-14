ALTER TABLE HIS_SERVICE 
ADD (BED_PTTT_GROUP_ID NUMBER(19) );

COMMENT ON COLUMN HIS_SERVICE.BED_PTTT_GROUP_ID IS 'Phan loai PTTT ap dung cho dich vu giuong ngoai khoa (tham chieu HIS_PTTT_GROUP.ID). Chi co y nghia voi dich vu loai Giuong. null = dich vu giuong khong phan hang theo phau thuat (mac dinh)';
