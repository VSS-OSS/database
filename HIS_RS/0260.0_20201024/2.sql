WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('XML.EXPORT.4210.IS_TREATMENT_DAY_COUNT_6556', null, 
'Cấu hình hiển thị số ngày điều trị trên xml, vỏ bệnh án, báo cáo, bảng kê theo công thức tổng số ngày điều trị = ngày ra - ngày vào + 1 đối với diện trị nội trú và ngoại trú', null);

COMMIT;