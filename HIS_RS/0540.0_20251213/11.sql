UPDATE HIS_CONFIG SET DESCRIPTION =
'Tùy chọn sắp xếp thứ tự trong phiếu lĩnh thuốc'|| CHR(13) || CHR(10) ||
'- 1: Sắp xếp theo thứ tự kê của người dùng và tên thuốc.' || CHR(13) || CHR(10) ||
'- 2: Sắp xếp theo thứ tự được cấu hình trong đường dùng (nhỏ --> lớn), cùng đường dùng thì sắp xếp theo tên thuốc.' || CHR(13) || CHR(10) ||
'- 3: Sắp xếp theo thứ tự được cấu hình trong đường dùng (lớn --> nhỏ), cùng đường dùng thì sắp xếp theo tên thuốc.' || CHR(13) || CHR(10) ||
'- 4: Sắp xếp theo tên đơn vị tính, cùng đường dùng thì sắp xếp theo tên thuốc.' || CHR(13) || CHR(10) ||
'- 5: Sắp xếp theo nếu là thuốc thì lên đầu, cùng là thuốc thì sắp xếp theo thứ tự hiển thị của loại thuốc tăng dần, nếu cùng thứ tự hiển thị của loại thuốc thì sắp xếp theo tên thuốc tăng dần.' || CHR(13) || CHR(10) ||
'- 6: Săp sếp theo thứ tự đơn vị tính. cùng thứ tự thì sắp xếp theo tên thuốc'
WHERE KEY = 'HIS.Desktop.Plugins.AggrExpMest.OderOption';
COMMIT;
