ALTER TABLE EMR_SIGNER 
ADD (SIGNATURE_DISPLAY_TYPE NUMBER(19) );

COMMENT ON COLUMN EMR_SIGNER.SIGNATURE_DISPLAY_TYPE IS '0: khong hien thi chu ky, 1: chi hien thi thong tin ky, 2: chi hien thi anh chu ky, 3: hien thi ca anh va thong tin ky';
