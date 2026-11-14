--chạy từng câu lệnh (khối lệnh nếu không sẽ lỗi)

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.BHYT', '01', 'Mã của đối tượng bệnh nhân BHYT');
INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.TransactionBill.Repay', '1', 'Mở module hoàn ứng khi đóng màn hình thanh toán');
INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('CONFIG_KEY__SO_BENH_NHAN_TREN_DANH_SACH_CHO_KHAM_VA_CLS', '10', 'Số bệnh nhân trên danh sách chờ khám và CLS ở chức năng màn hình chờ');
INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.TransactionBill.IsKetChuyen', '1', 'Không mặc định sử dụng kết chuyển khi thanh toán. Khi có khai báo thẻ cấu hình này, và giá trị = 1 => khi thanh toán sẽ mặc định ko check vào checkbox "Có kết chuyển". Nếu không khai báo thẻ hoặc giá trị khác 1 > khi thanh toán sẽ mặc định check vào checkbox "Có kết chuyển"');
INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('CONFIG_KEY__SO_BENH_NHAN_TREN_DANH_SACH_CHO_KHAM_CLS', '10', 'Số bệnh nhân trên danh sách chờ khám và CLS ở chức năng màn hình chờ');

ALTER TABLE HIS_SERE_SERV  
MODIFY (TDL_MEDICINE_CONCENTRA VARCHAR2(500 BYTE) );

drop type T_SERE_SERV;

create or replace type T_HIS_SERE_SERV AS OBJECT
(
  ADD_PRICE                    NUMBER(19, 4),
 AMOUNT                       NUMBER(19, 2),
 APP_CREATOR                  VARCHAR2(50),
 APP_MODIFIER                 VARCHAR2(50),
 BLOOD_ID                     NUMBER(19),
 CREATE_TIME                  NUMBER(14),
 CREATOR                      VARCHAR2(50),
 DISCOUNT                     NUMBER(19, 4),
 EKIP_ID                      NUMBER(19),
 EXECUTE_TIME       		  NUMBER(14),
 GROUP_CODE                   VARCHAR2(50),
 HEIN_APPROVAL_ID             NUMBER(19),
 HEIN_CARD_NUMBER             VARCHAR2(15),
 HEIN_LIMIT_PRICE             NUMBER(19, 4),
 HEIN_LIMIT_RATIO             NUMBER(5, 4),
 HEIN_NORMAL_PRICE            NUMBER(19, 4),
 HEIN_PRICE                   NUMBER(19, 4),
 HEIN_RATIO                   NUMBER(19, 4),
 ID                           NUMBER(19),
 INVOICE_ID                   NUMBER(19),
 IS_ACTIVE                    NUMBER(2),
 IS_ADDITION                  NUMBER(2),
 IS_DELETE                    NUMBER(2),
 IS_EXPEND                    NUMBER(2),
 IS_NO_EXECUTE                NUMBER(2),
 IS_NO_HEIN_DIFFERENCE        NUMBER(2),
 IS_NO_PAY                    NUMBER(2),
 IS_OUT_PARENT_FEE            NUMBER(2),
 IS_SPECIMEN                  NUMBER(2),
 JSON_PATIENT_TYPE_ALTER      VARCHAR2(2000),
 MATERIAL_ID                  NUMBER(19),
 MEDICINE_ID                  NUMBER(19),
 MODIFIER                     VARCHAR2(50),
 MODIFY_TIME                  NUMBER(14),
 ORIGINAL_PRICE               NUMBER(19, 4),
 OVERTIME_PRICE               NUMBER(19, 4),
 PACKAGE_ID                   NUMBER(19),
 PARENT_ID                    NUMBER(19),
 PATIENT_TYPE_ID              NUMBER(19),
 PRICE                        NUMBER(19, 4),
 SERVICE_ID                   NUMBER(19),
 SERVICE_REQ_ID               NUMBER(19),
 SHARE_COUNT                  NUMBER(19),
 STENT_ORDER                  NUMBER(19),
 TDL_ACTIVE_INGR_BHYT_CODE    VARCHAR2(20),
 TDL_ACTIVE_INGR_BHYT_NAME    VARCHAR2(1000),
 TDL_EXECUTE_BRANCH_ID        NUMBER(19),
 TDL_EXECUTE_DEPARTMENT_ID    NUMBER(19),
 TDL_EXECUTE_GROUP_ID         NUMBER(19),
 TDL_EXECUTE_ROOM_ID          NUMBER(19),
 TDL_HEIN_ORDER               VARCHAR2(20),
 TDL_HEIN_SERVICE_BHYT_CODE   VARCHAR2(20),
 TDL_HEIN_SERVICE_BHYT_NAME   VARCHAR2(500),
 TDL_HEIN_SERVICE_TYPE_ID     NUMBER(19),
 TDL_HST_BHYT_CODE      VARCHAR2(2),
 TDL_INTRUCTION_DATE          NUMBER(14),
 TDL_INTRUCTION_TIME          NUMBER(14),
 TDL_MEDICINE_BID_NUM_ORDER   VARCHAR2(50),
 TDL_MEDICINE_CONCENTRA       VARCHAR2(500),
 TDL_MEDICINE_PACKAGE_NUMBER  VARCHAR2(100),
 TDL_MEDICINE_REGISTER_NUMBER VARCHAR2(100),
 TDL_PATIENT_ID               NUMBER(19),
 TDL_REQUEST_DEPARTMENT_ID    NUMBER(19),
 TDL_REQUEST_LOGINNAME        VARCHAR2(50),
 TDL_REQUEST_ROOM_ID          NUMBER(19),
 TDL_REQUEST_USERNAME         VARCHAR2(100),
 TDL_SERVICE_CODE             VARCHAR2(25),
 TDL_SERVICE_NAME             VARCHAR2(500),
 TDL_SERVICE_REQ_CODE         VARCHAR2(12),
 TDL_SERVICE_REQ_TYPE_ID      NUMBER(19),
 TDL_SERVICE_TYPE_ID          NUMBER(19),
 TDL_SERVICE_UNIT_ID          NUMBER(19),
 TDL_SPECIALITY_CODE          VARCHAR2(3),
 TDL_TREATMENT_CODE           VARCHAR2(12),
 TDL_TREATMENT_ID             NUMBER(19),
 VAT_RATIO                    NUMBER(19, 4)
)
;

create or replace TYPE T_SERE_SERV IS TABLE OF T_HIS_SERE_SERV;