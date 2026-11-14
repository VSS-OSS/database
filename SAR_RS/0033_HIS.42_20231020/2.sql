INSERT INTO SAR_REPORT_TEMPLATE (
    REPORT_TYPE_ID,
    REPORT_TEMPLATE_CODE,
    REPORT_TEMPLATE_NAME,
    REPORT_TEMPLATE_URL
)
    SELECT
        (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00290'),
        'MRS00290_1',
        'Báo cáo doanh thu gom nhóm theo khoa chỉ định, chi tiết theo hồ sơ',
        '{"FILE_NAME":"MRS00290_1_DoanhThuKhoaChiDinh.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00290_1_DoanhThuKhoaChiDinh.xlsx","EXTENSION":""}'
    FROM
        DUAL
    WHERE
        NOT EXISTS (SELECT 1 FROM SAR_REPORT_TEMPLATE WHERE REPORT_TEMPLATE_CODE = 'MRS00290_1');
		
INSERT INTO SAR_REPORT_TEMPLATE (
    REPORT_TYPE_ID,
    REPORT_TEMPLATE_CODE,
    REPORT_TEMPLATE_NAME,
    REPORT_TEMPLATE_URL
)
    SELECT
        (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00555'),
        'MRS00555_1',
        'Báo cáo giao ban. Hiển thị số lượng bệnh nhân theo khoảng thời gian',
        '{"FILE_NAME":"MRS00555_1_BaoCaoGiaoBan_SoLuongBenhNhanTheoKhoangThoiGian.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00555_1_BaoCaoGiaoBan_SoLuongBenhNhanTheoKhoangThoiGian.xlsx","EXTENSION":""}'
    FROM
        DUAL
    WHERE
        NOT EXISTS (SELECT 1 FROM SAR_REPORT_TEMPLATE WHERE REPORT_TEMPLATE_CODE = 'MRS00555_1');

COMMIT;