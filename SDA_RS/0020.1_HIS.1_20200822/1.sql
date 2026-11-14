INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, VALUE_TYPE, VALUE_ALLOW_IN, DESCRIPTION) VALUES ('CONFIG_KEY__CHE_DO_IN_GOP_PHIEU_LINH', '0', 'long', '0,1', 'Chế độ in phiếu lĩnh theo bệnh nhân. 1: In phiếu tổng hợp (gộp các loại trong 1 phiếu). 0: In tách thành nhiều phiếu tương ứng với từng loại');

INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, VALUE_TYPE, VALUE_ALLOW_IN, DESCRIPTION) VALUES ('CONFIG_KEY__CHE_DO_IN_GOP_PHIEU_TRA', '0', 'long', '0,1', 'Chế độ in phiếu trả theo bệnh nhân. 1: In phiếu tổng hợp (gộp các loại trong 1 phiếu). 0: In tách thành nhiều phiếu tương ứng với từng loại');

commit;
