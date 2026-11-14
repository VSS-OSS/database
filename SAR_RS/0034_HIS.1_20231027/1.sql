INSERT INTO SAR_REPORT_TEMPLATE (
    REPORT_TYPE_ID,
    REPORT_TEMPLATE_CODE,
    REPORT_TEMPLATE_NAME,
    REPORT_TEMPLATE_URL
)
    SELECT
        (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00346'),
        'MRS00346_1',
        'Báo cáo chi phí khám chữa bệnh theo hồ sơ',
        '{"FILE_NAME":"MRS00346_1_ChiPhiKhamChuaBenh.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00346_1_ChiPhiKhamChuaBenh.xlsx","EXTENSION":"xlsx"}'
    FROM
        DUAL
    WHERE
        NOT EXISTS (SELECT 1 FROM SAR_REPORT_TEMPLATE WHERE REPORT_TEMPLATE_CODE = 'MRS00346_1');
COMMIT;