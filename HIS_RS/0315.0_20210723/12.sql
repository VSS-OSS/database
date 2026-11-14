INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.AggrExpMest.OderOption','1','Tùy chọn sắp xếp thứ tự trong phiếu lĩnh thuốc' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Sắp xếp theo thứ tự kê của người dùng và tên thuốc.'  || CHR(13) || CHR(10) ||
'- 2: Sắp xếp theo thứ tự được cấu hình trong đường dùng (nhỏ --> lớn), cùng đường dùng thì sắp xếp theo tên thuốc.'  || CHR(13) || CHR(10) ||
'- 3: Sắp xếp theo thứ tự được cấu hình trong đường dùng (lớn --> nhỏ), cùng đường dùng thì sắp xếp theo tên thuốc.','HIS.Desktop.Plugins.AggrExpMestPrintFilter');
commit;
