INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Config.VAIS.ASR','wss://nhaplieu.vais.vn|example_api|v1|800|16000|general',('Tùy chỉnh thiết lập các tham số của hệ thống tích hợp VAIS voice to text. Các tham số phân tách nhau bằng dấu |'|| CHR(13) || CHR(10) || 
'+ Tham số đầu tiên: địa chỉ webservice của VAIS. Vd: wss://nhaplieu.vais.vn'|| CHR(13) || CHR(10) || 
'+ Tham số thứ 2: Api key, vd: example_api' || CHR(13) || CHR(10) || 
'+ Tham số thứ 3: version, mặc định giá trị v1' || CHR(13) || CHR(10) || 
'+ Tham số thứ 4: giá trị thời gian định kỳ gửi dữ liệu thu âm được sang service của VAIS (BufferMillisecond), đơn vị mini giây. Mặc định 800' || CHR(13) || CHR(10) || 
'+ Tham số thứ 5: giá trị SampleRate của âm thanh thu trực tiếp từ voice, mặc định 16000' || CHR(13) || CHR(10) || 
'+ Tham số thứ 6: modelName gồm các giá trị: ' || CHR(13) || CHR(10) || 
'  ++ Mô hình cơ bản : general' || CHR(13) || CHR(10) || 
'  ++ Mô hình y tế: combine_vinbrain_tiny_medical' || CHR(13) || CHR(10) || 
'  ++ Mô hình y tế tối ưu trên tập của isofh : graph_nosp_ngram_combine_isofh_tiny_medical' || CHR(13) || CHR(10) || 
'  ++ Trả về dữ liệu ngày tháng: date' || CHR(13) || CHR(10) || 
'  ++ trả về các ký tự chữ cái và con số: char_digit' || CHR(13) || CHR(10) || 
'Mặc định là general'
), '');

COMMIT;