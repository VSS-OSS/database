-- vCong 52461 - Tao du tru v2 (AnticipateCreateV2)
-- Bo sung cot ghi chu (NOTE) cho 3 bang chi tiet phieu du tru.
-- Additive, nullable -> an toan da vien, khong anh huong phieu cu / man Tao du tru hien tai.

ALTER TABLE HIS_ANTICIPATE_METY ADD (NOTE VARCHAR2(2000 BYTE));
COMMENT ON COLUMN HIS_ANTICIPATE_METY.NOTE IS 'Ghi chu tung dong du tru (nguoi dung nhap tren man Tao du tru v2)';

ALTER TABLE HIS_ANTICIPATE_MATY ADD (NOTE VARCHAR2(2000 BYTE));
COMMENT ON COLUMN HIS_ANTICIPATE_MATY.NOTE IS 'Ghi chu tung dong du tru (nguoi dung nhap tren man Tao du tru v2)';

ALTER TABLE HIS_ANTICIPATE_BLTY ADD (NOTE VARCHAR2(2000 BYTE));
COMMENT ON COLUMN HIS_ANTICIPATE_BLTY.NOTE IS 'Ghi chu tung dong du tru (nguoi dung nhap tren man Tao du tru v2)';
