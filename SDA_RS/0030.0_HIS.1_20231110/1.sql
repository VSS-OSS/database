UPDATE SDA_CONFIG_APP SET DESCRIPTION = 'Chọn chế độ in phiếu lĩnh thuốc gây nghiện, hướng tâm thần.'|| CHR(13) || CHR(10) ||
'3: In riêng thuốc gây nghiện, thuốc hướng thần, thuốc thường và sản phẩm hỗ trợ trong kho, thuốc thường ngoài kho, sản phẩm hỗ trợ ngoài kho (bao gồm TPCN ngoài kho và vật tư ngoài kho)'|| CHR(13) || CHR(10) ||
'2: In riêng thuốc gây nghiện, thuốc hướng thần, thuốc thường, sản phẩm hỗ trợ (bao gồm TPCN và vật tư).'|| CHR(13) || CHR(10) ||
'1: In tổng hợp.'|| CHR(13) || CHR(10) ||
'0: In riêng thuốc gây nghiện, thuốc hướng thần, thuốc thường, thực phẩm chức năng'
WHERE KEY = 'CONFIG_KEY__CHE_DO_IN_TACH_DON_THUOC';
COMMIT;