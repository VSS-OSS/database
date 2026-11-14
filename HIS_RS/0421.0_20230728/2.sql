UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Cấu hình địa chỉ kết nối đến server Pacs:' || CHR(13) || CHR(10) ||
                    '   - RoomCode và Address bắt buộc' || CHR(13) || CHR(10) ||
                    '   - Nếu pacs vietsens thì trường port không bắt buộc' || CHR(13) || CHR(10) ||
                    '   - Nếu pacs sancy thì trường port bắt buộc' || CHR(13) || CHR(10) ||
                    '   - Api là thông tin đường dẫn xem kết quả trên hệ thống PACS với các tham số động' || CHR(13) || CHR(10) ||
                    '       - :idChiDinh - AccessNo, ID đinh danh dịch vụ;' || CHR(13) || CHR(10) ||
                    '       - :idBenhNhan - Mã bệnh nhân;' || CHR(13) || CHR(10) ||
                    '       - :idDotVaoVien - Mã hồ sơ điều trị' || CHR(13) || CHR(10) ||
                    '       - <#PACS_BASE_URI;> - Địa chỉ hệ thống PACS khai báo trong ConfigSystem.xml' || CHR(13) || CHR(10) ||
                    'Ví dụ: [{"RoomCode":"HA1","Address":"192.168.1.37","Port":9999,"Api":":8080?studyUID=:idChiDinh"},{"RoomCode":"HA2","Address":"192.168.1.37","Port":9999,"Api":":8080?studyUID=:idChiDinh"}]'
  WHERE Key = 'MOS.PACS.ADDRESS';