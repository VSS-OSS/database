UPDATE SAR_REPORT_TYPE SET REPORT_TYPE_NAME = 'Báo cáo tai nạn thương tích' where REPORT_TYPE_CODE = 'TKB0000002';
commit;
UPDATE SAR_REPORT_TEMPLATE SET REPORT_TEMPLATE_CODE = 'TKB0000002a' where REPORT_TEMPLATE_CODE = 'TKB0000002';
 --Them mau bao cao TKB0000002b
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'TKB0000002'),'TKB0000002b','Báo cáo danh sách tai nạn thương tích','{"FILE_NAME":"TKB0000002b_DanhSachTaiNanThuongTich.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\TKB0000002b_DanhSachTaiNanThuongTich.xlsx","EXTENSION":"xlsx"}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'TKB0000002b');
commit;