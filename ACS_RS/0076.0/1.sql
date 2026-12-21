-- TK-751: quyen "Tao ho so tre so sinh" (api HisBaby/CreateTreatment, man Thong tin tre so sinh). MOS: HisBabyCFG.ControlCode_CreateBabyTreatment
-- Tai khoan quan tri luon duoc phep. Cac tai khoan khac phai duoc gan quyen nay trong vai tro thi moi tao duoc ho so cho tre.
-- Chay tren ACS_RS (khong chay bang ket noi HIS_RS). Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO ACS_CONTROL (CONTROL_CODE, CONTROL_NAME, APPLICATION_ID)
SELECT 'HIS000067', N'Tạo hồ sơ trẻ sơ sinh',
       (SELECT ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS')
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ACS_CONTROL WHERE CONTROL_CODE = 'HIS000067')
/

COMMIT
/
