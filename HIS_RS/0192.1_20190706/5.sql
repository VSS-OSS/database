WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES('MOS.HIS_TREATMENT.MUST_HAVE_MEDI_RECORD_TYPE_WHEN_FINISHING', '0', '1: Bắt buộc chọn loại bệnh án khi kết thúc điều trị. Khác: Không bắt buộc');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.IS_AUTO_CREATE_SALE_EXP_MEST', '0', '1: Tự động tạo phiếu xuất bán khi kê đơn ngoài kho. 0: Không tự động');

UPDATE HIS_CONFIG SET DESCRIPTION = '1: Với đối tượng bệnh nhân không phải là BHYT và đối tượng điều trị là Khám thì tự động focus vào tab "Thuốc - vật tư mua ngoài". Khác 1: Không tự động.' WHERE KEY='HIS.Desktop.Plugins.AssignPrescription.IsDefaultFocusMedicineTabPage';

INSERT INTO HIS_CONFIG(KEY, DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.DEFAULT_DRUG_STORE_PATIENT_TYPE_CODE', 'Mã đối tượng thanh toán mặc định khi tự động tạo phiếu xuất bán khi kê nhà thuốc');

ALTER TABLE HIS_ROOM 
ADD (DEFAULT_DRUG_STORE_ID NUMBER(19) );

ALTER TABLE HIS_ROOM
ADD CONSTRAINT HIS_ROOM_FK5 FOREIGN KEY
(
  DEFAULT_DRUG_STORE_ID 
)
REFERENCES HIS_MEDI_STOCK
(
  ID 
)
ENABLE;

COMMENT ON COLUMN HIS_ROOM.DEFAULT_DRUG_STORE_ID IS 'Nha thuoc (kho kinh doanh) (medi_stock_id) mac dinh khi ke don tai phong nay';


UPDATE HIS_ROOM SET DEFAULT_DRUG_STORE_ID = (SELECT ID FROM HIS_MEDI_STOCK M WHERE m.medi_stock_code = (SELECT VALUE FROM HIS_CONFIG C WHERE C.KEY = 'HIS.Desktop.Plugins.AssignPrescription.DefaultDrugStoreCode'))
WHERE ROOM_TYPE_ID = 1 AND DEFAULT_DRUG_STORE_ID IS NULL;

DELETE FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.DefaultDrugStoreCode';