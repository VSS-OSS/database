INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_MEDICINE.IS_SET_BHYT_INFO_FROM_TYPE_BY_DEFAULT', '1', 'Cấu hình tự động điền mặc định thông tin "Tên BHYT" và "Quy cách đóng gói" từ danh mục loại thuốc khi tạo/sửa thầu và nhập thuốc/vật tư hay không' || CHR(13) || CHR(10)  || CHR(13) || CHR(10) ||
'-1: Tự động mặc định điền '  || CHR(13) || CHR(10) ||
'-0: Không tự động mặc định điền ', 'HIS.Desktop.Plugins.ImpMestCreate,HIS.Desktop.Plugins.BidCreate,HIS.Desktop.Plugins.BidUpdate');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('XML.EXPORT.4210.XML1.TRANSFER_OPTION', null, 'Cấu hình có bổ sung thông tin MA_NOI_DI, MA_NOI_DEN theo công văn 5149/BYT-BH vào XML 4210 hay không' || CHR(13) || CHR(10) ||
'-1: Bổ sung thông tin MA_NOI_DI, MA_NOI_DEN'  || CHR(13) || CHR(10) ||
'-Khác: Không bổ sung thông tin MA_NOI_DI, MA_NOI_DEN', 'HIS.Desktop.Plugins.ExportXmlQD4210');

commit;