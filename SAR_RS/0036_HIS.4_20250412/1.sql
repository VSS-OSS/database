insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00312'),'MRS0031210','BẢNG TỔNG HỢP CHI TIẾT XUẤT THUỐC, VẬT TƯ SỬ DỤNG','{"FILE_NAME":"MRS0031210_BangTongHopChiTietXuatThuocVatTuSuDung.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS0031210_BangTongHopChiTietXuatThuocVatTuSuDung.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS0031210');
commit;

