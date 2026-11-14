INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.IsUseEmrSystem','1','Cấu hình bật tắt chế độ sử dụng hệ thống Bệnh án điện tử (EMR) - ký số hay không. Đăt 1: sử dụng. Đặt khác 1: không sử dụng.');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_SERE_SERV.IS_USING_BED_TEMP','0','1: Có sử dụng cơ chế giường tạm tính. Khi bật tính năng này, hệ thống sẽ tạm tính chi phí tiền giường ngay khi người dùng gán giường cho BN mà chưa nhập thời gian kết thúc, khi đó cho phép cảnh báo nợ viện phí mà không cần phải chốt giường hàng ngày');
     
UPDATE HIS_CONFIG SET DESCRIPTION = 'Cảnh báo Số lượng khả nhập của thuốc/vật tư trong gói thầu theo giá trị khai báo"' WHERE KEY = 'HIS.DESKTOP.IMP_MEST_CREATE.BID_MEDI_MATE.ALERT_AMOUNT';
