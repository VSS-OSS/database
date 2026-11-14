INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.CONG_MUA_SAM.IS_ENABLED',
       '',
       '0',
       'Tích hợp Cổng mua sắm (việc 58605). Công tắc chung phía HIS.'
        || CHR(13) || CHR(10) || '1: Bật. Khi sửa, xóa, hủy thực nhập, đưa về nháp, từ chối phiếu nhập từ nhà cung cấp và khi sửa, hủy thực xuất, xóa phiếu xuất trả nhà cung cấp, HIS hỏi Cổng mua sắm trước (khóa nút trên màn hình, kiểm tra lại ở máy chủ); chặn phiếu nhập nhà cung cấp có hàng của nhiều quyết định thầu.'
        || CHR(13) || CHR(10) || 'Khác 1 / rỗng: Tắt (mặc định) - không gọi Cổng mua sắm, thao tác như hiện tại.'
        || CHR(13) || CHR(10) || 'Các API cho Cổng mua sắm gọi (api/cong-mua-sam/...) không phụ thuộc khóa này mà chỉ hoạt động khi đã khai khóa MOS.CONG_MUA_SAM.InboundApiKeys trong Web.config của MOS.',
       '01460',
       'HIS.Desktop.Plugins.HisImportMestMedicine,HIS.Desktop.Plugins.HisExportMestMedicine,HIS.Desktop.Plugins.ManuImpMestEdit,HIS.Desktop.Plugins.ImpMestViewDetail',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CONG_MUA_SAM.IS_ENABLED');