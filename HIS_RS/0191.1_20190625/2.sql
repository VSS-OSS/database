WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.BHYT.CALC_MATERIAL_PACKAGE_PRICE_OPTION', '0', '0: Chỉ có vật tư do phòng thực hiện dịch vụ chỉ định mới được tính vào gói vật tư y tế. 1: Không ràng buộc về khoa/phòng chỉ định vật tư');