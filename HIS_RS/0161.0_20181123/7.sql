update his_config set description = 'Có cho phép trả kết quả xét nghiệm khi chưa đủ kết quả các chỉ số hay không?
giá trị 1: cho phép
giá trị 0: không cho phép
giá trị 2: hỏi bạn có muốn trả kết quả không, nếu có thì cho trả bình thường. Nếu không thì không cho trả.' where key = 'LIS.SAMPLE__IS_ALLOW_SAVE_WHEN_NOT_FULL_VALUES';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ConnectionTest__AutoReturnResultBeforePrint','0','Thêm cấu hình có tự động trả kết quả LIS hay không ?
1- tự động
0- không tự động');
DELETE FROM HIS_CONFIG WHERE KEY = 'MRS.HIS_SERVICE_TYPE.SERVICE_TYPE_CODE.CLS';