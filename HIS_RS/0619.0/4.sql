INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SERVICE_REQ.BLOOD_BAG_EXTERNAL_STOCK_LOGINNAME',
       NULL,
       NULL,
       'Tên đăng nhập tài khoản kho máu ngoài (Minh Tâm) dùng gọi HIS, nhiều tài khoản cách nhau dấu phẩy. Dùng kèm khóa MOS.HIS_SERVICE_REQ.SPLIT_BLOOD_SERVICE_BY_BAG = 1 (tách y lệnh chế phẩm máu theo túi).' || CHR(13) || CHR(10) ||
       '- Có giá trị:' || CHR(13) || CHR(10) ||
       '  + Lưu chỉ định chế phẩm máu theo túi thì gửi mỗi túi một phiếu sang kho máu Minh Tâm (địa chỉ theo khóa HIS.Desktop.Plugins.HisAssignBlood.MediStockExternal_MinhTam.BaseUrl). Kho máu báo lỗi thì không lưu chỉ định. Danh mục Loại máu phải khai loại máu có mã trùng mã dịch vụ chế phẩm (mã thành phần, thể tích lấy từ đó).' || CHR(13) || CHR(10) ||
       '  + Tài khoản này gọi Bắt đầu, Kết thúc, Hủy kết thúc, Hủy bắt đầu (api/HisServiceReq/StartByCode, FinishByCode, UnfinishByCode, UnstartByCode và các API theo ID) trên y lệnh túi đã gửi kho thì chỉ đổi trạng thái túi ở kho máu, không đổi trạng thái y lệnh.' || CHR(13) || CHR(10) ||
       '  + Túi kho máu đã xuất: không xóa được y lệnh, không bỏ được dòng máu ở Sửa chỉ định, không đánh dấu Không thực hiện dòng máu.' || CHR(13) || CHR(10) ||
       '  + Túi kho máu hoàn trả hoặc hủy: khoa xóa được dòng máu bằng chức năng "Xóa dòng máu" ở Danh sách y lệnh, xét nghiệm và kết quả giữ nguyên.' || CHR(13) || CHR(10) ||
       '- Để trống: Như hiện tại - không gửi kho máu, không khóa dòng máu, ẩn chức năng "Xóa dòng máu".' || CHR(13) || CHR(10) ||
       'Lưu ý: khai xong phải nạp lại cấu hình MOS thì khóa mới có hiệu lực',
       '01527',
       'HIS.Desktop.Plugins.ServiceReqList',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.BLOOD_BAG_EXTERNAL_STOCK_LOGINNAME');
COMMIT;