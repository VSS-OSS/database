ALTER TABLE EMR_DOCUMENT_TYPE 
ADD (DOC_ROLE_TAG VARCHAR2(10) DEFAULT 'other' );

ALTER TABLE EMR_DOCUMENT_TYPE 
ADD (SORT_MODE VARCHAR2(10) DEFAULT 'NORMAL' );

COMMENT ON COLUMN EMR_DOCUMENT_TYPE.DOC_ROLE_TAG IS 'order: phieu chi dinh, result: phieu ket qua, other: cac loai con lai';

COMMENT ON COLUMN EMR_DOCUMENT_TYPE.SORT_MODE IS 'NORMAL: sap xep thong thuong, PAIR: kich hoat ghep cap chi dinh - ket qua. VChi set PAIR cho loai phieu chi dinh va phieu ket qua.';
