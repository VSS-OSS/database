--- truong hop loi script nay can kiem tra lai du lieu dieu tiet thau cua vien vi sao so luong dieu tiet lai lon hon so luong thau
ALTER TABLE HIS_BID_MATERIAL_TYPE
ADD CONSTRAINT HIS_BID_MATERIAL_TYPE_CHK6 CHECK 
(AMOUNT + NVL(ADJUST_AMOUNT,0) >= 0)
ENABLE;

ALTER TABLE HIS_BID_MEDICINE_TYPE
ADD CONSTRAINT HIS_BID_MEDICINE_TYPE_CHK5 CHECK 
(AMOUNT + NVL(ADJUST_AMOUNT,0) >= 0)
ENABLE;
