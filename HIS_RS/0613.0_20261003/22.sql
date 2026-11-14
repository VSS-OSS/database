UPDATE HIS_CONFIG
SET DESCRIPTION =
TO_CLOB('Cấu hình mẫu chi tiết gửi hóa đơn điện tử:') || CHR(13) || CHR(10) ||
'1: Hồ sơ viện phí không phải diện khám sẽ hiển thị 1 dòng "Thu viện phí nhân dân". Hồi sơ viện phí diện khám sẽ hiển thị chi tiết dịch vụ. Hồ sơ bhyt hiển thị % BHYT và tổng hợp các loại dịch vụ không thanh toán bhyt.' || CHR(13) || CHR(10) ||
'2: Chỉ hiển thị 1 dòng V/P.' || CHR(13) || CHR(10) ||
'3: Chỉ hiển thị 1 dòng THANH TOÁN VIỆN PHÍ.' || CHR(13) || CHR(10) ||
'4: Hiển thị chi tiết các dịch vụ được thanh toán.' || CHR(13) || CHR(10) ||
'5: Các dịch vụ có đối tượng thanh toán BHYT thì gộp lại 1 dòng. Các dịch vụ có đối tượng thanh toán khác BHYT thì hiển thị chi tiết từng dịch vụ.' || CHR(13) || CHR(10) ||
'6: Dữ liệu dịch vụ chỉ thể hiện thành 6 dòng với tên là nhóm dịch vụ.' || CHR(13) || CHR(10) ||
'      + Khám bệnh: Khám bệnh' || CHR(13) || CHR(10) ||
'      + Cận lâm sàng: Xét nghiệm, chẩn đoán hình ảnh, thăm dò chức năng, nội soi, siêu âm, giải phẫu bệnh.' || CHR(13) || CHR(10) ||
'      + Phẫu thuật thủ thuật: Thủ thuật, phẫu thuật, phục hồi chức năng' || CHR(13) || CHR(10) ||
'      + GIường bệnh: Giường' || CHR(13) || CHR(10) ||
'      + THuốc, VTYT: thuốc, dịch truyền, VTYT, máu và chế phẩm máu.' || CHR(13) || CHR(10) ||
'      + Dịch vụ khác: Suất ăn, dịch vụ khá' || CHR(13) || CHR(10) ||
'      + Phẫu thuật thủ thuật: Thủ thuật, phẫu thuật, phục hồi chức năng' || CHR(13) || CHR(10) ||
'      + Đối với thanh toán khác sẽ hiển thị chi tiết dịch vụ' || CHR(13) || CHR(10) ||
'7: Các dịch vụ có đối tượng thanh toán BHYT thì gộp lại 1 dòng tổng tiền bệnh nhân cùng chi trả.' || CHR(13) || CHR(10) ||
'      + Các dịch vụ có đối tượng thanh toán BHYT và có tiền bệnh nhân tự trả sẽ hiển thị chi tiết theo phần tiền bệnh nhân tự trả(tiền bn cùng chi trả cộng vào dòng gộp trên)' || CHR(13) || CHR(10) ||
'      + Các dịch vụ có đối tượng thanh toán khác BHYT thì hiển thị chi tiết từng dịch vụ.' || CHR(13) || CHR(10) ||
'8: Mẫu gom nhóm chi tiết hóa đơn theo cấu hình HIS.Desktop.Plugins.Library.ElectronicBill.Template.Detail' || CHR(13) || CHR(10) ||
'9: Gom nhóm dịch vụ theo đối tượng thanh toán.' || CHR(13) || CHR(10) ||
'      + Nếu có đối tượng thanh toán là BHYT thì hiển thị dòng đầu tiên là "Đồng chi trả bảo hiểm X%" với X là phần cùng chi trả BHYT.' || CHR(13) || CHR(10) ||
'      + Hiển thị tiền theo đối tượng sắp xếp theo tên đối tượng tăng dần.' || CHR(13) || CHR(10) ||
'      + Nếu có dịch vụ có đối tượng phụ thu thì tách phần tiền phụ thu và tiền bệnh nhân tự trả với đối tượng BHYT hiển thị tiền phụ thu ở cuối cùng.' || CHR(13) || CHR(10) ||
'10: Chi tiết cố định theo viện 199.' || CHR(13) || CHR(10) ||
'11: Mẫu gom nhóm chi tiết hóa đơn theo cấu hình HIS.Desktop.Plugins.Library.ElectronicBill.Template.Detail và hiển thị trên 1 dòng theo định dạng tên hàng hóa: Tên nhóm (tổng tiền của nhóm) ngăn cách nhau bởi dấu chấm phẩy' || CHR(13) || CHR(10) ||
'12: Mẫu gom thành 1 dòng hiển thị tổng tiền theo các loại dịch vụ, theo 2 nhóm: thu phí và phần trăm hưởng BHYT (phần cùng chi trả).' || CHR(13) || CHR(10) ||
'      + Tên hàng thể hiện số tiền bệnh nhân phải trả, chia làm 2 khoản: thu phí và BHYT.' || CHR(13) || CHR(10) ||
'      + Chi tiết theo từng nhóm loại dịch vụ BHYT (HIS_HEIN_SERVICE_TYPE) theo mã bảo hiểm y tế quy định (BHYT_CODE).' || CHR(13) || CHR(10) ||
'13: Giống mẫu 1 (gom dịch vụ BHYT thành 1 dòng đồng chi trả theo diện điều trị của lần đổi đối tượng thanh toán cuối, dịch vụ ngoài BHYT liệt kê theo nhóm), chỉ khác: diện "Điều trị nội trú ban ngày" hiển thị "X% bệnh nhân đồng chi trả - Viện phí bệnh án nội trú" (BHYT trả 100%: "Thu viện phí - Viện phí bệnh án nội trú") thay cho "X% bệnh nhân đồng chi trả - Khám bệnh" của mẫu 1.' || CHR(13) || CHR(10) ||
'      + Các diện Khám bệnh, Điều trị ngoại trú, Điều trị nội trú và diện khác: giống mẫu 1.' || CHR(13) || CHR(10) ||
'      + Dùng cho viện có bệnh án nội trú ban ngày (VD: BV Y học cổ truyền Quảng Nam). Chuyển từ mẫu 1 sang 13 không cần cấu hình thêm; in hóa đơn nháp dùng được.' || CHR(13) || CHR(10) ||
'14: Cấu hình chi tiết theo BVND 115 - gom dịch vụ theo loại dịch vụ, mỗi nhóm 1 dòng: đơn vị "khoản", số lượng 1, đơn giá = thành tiền = tiền bệnh nhân phải trả của nhóm. Thứ tự dòng: Khám bệnh; Xét nghiệm; Chẩn đoán hình ảnh; Thăm dò chức năng; Nội soi; Siêu âm; Giải phẫu bệnh; Phẫu thuật - Thủ thuật; Giường; Thuốc, dịch truyền; Vật tư y tế; Dịch vụ khác.' || CHR(13) || CHR(10) ||
'      + Phẫu thuật - Thủ thuật: Thủ thuật, phẫu thuật, phục hồi chức năng.' || CHR(13) || CHR(10) ||
'      + Dịch vụ khác: Suất ăn, dịch vụ khác, máu và chế phẩm máu, dịch vụ không có loại (thanh toán khác).' || CHR(13) || CHR(10) ||
'      + Nhóm không có dịch vụ thì không hiển thị dòng. Không có dòng đồng chi trả BHYT riêng (tiền cùng chi trả gộp vào từng nhóm).' || CHR(13) || CHR(10) ||
'      + Giao dịch xuất bán nhà thuốc không gom nhóm: luôn hiển thị chi tiết từng mặt hàng theo mẫu nhà thuốc, kể cả màn Xuất hóa đơn điện tử tổng hợp tick Nhà thuốc. In hóa đơn nháp dùng được.'
WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.Template';

COMMIT;
