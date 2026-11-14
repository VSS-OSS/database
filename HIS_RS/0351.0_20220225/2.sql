
UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn sắp xếp thứ tự trong phiếu lĩnh thuốc' || CHR(13) || CHR(10) ||
'- 1: Sắp xếp theo thứ tự kê của người dùng và tên thuốc.' || CHR(13) || CHR(10) ||
'- 2: Sắp xếp theo thứ tự được cấu hình trong đường dùng (nhỏ --> lớn), cùng đường dùng thì sắp xếp theo tên thuốc.' || CHR(13) || CHR(10) ||
'- 3: Sắp xếp theo thứ tự được cấu hình trong đường dùng (lớn --> nhỏ), cùng đường dùng thì sắp xếp theo tên thuốc.' || CHR(13) || CHR(10) ||
'- 4: Sắp xếp theo tên đơn vị tính, cùng đường dùng thì sắp xếp theo tên thuốc.' where key ='HIS.Desktop.Plugins.AggrExpMest.OderOption';

COMMIT;