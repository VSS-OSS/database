UPDATE LIS_CONFIG SET DESCRIPTION ='Tùy chọn cho phép lưu giá trị chỉ số rỗng hay không.'|| CHR(13) || CHR(10) ||
'- 1: Có.'|| CHR(13) || CHR(10) ||
'- 0: Không.'|| CHR(13) || CHR(10) ||
'- 2: Cảnh hỏi người dùng có muốn lưu hay không.'|| CHR(13) || CHR(10) ||
'- 3: Không cho phép lưu các chỉ số rỗng được ánh xạ chỉ số máy theo máy trả kết quả xét nghiệm hoặc các chỉ số không ánh xạ với chỉ số máy.'|| CHR(13) || CHR(10) ||
'Mặc định 0'
WHERE KEY = 'LIS_RESULT.SAVE_RESULT.ALLOW_WHEN_EMPTY_OPTION';

UPDATE LIS_CONFIG SET DESCRIPTION ='Có cho phép trả kết quả xét nghiệm khi chưa đủ kết quả các chỉ số hay không?'|| CHR(13) || CHR(10) ||
'- giá trị 0: không cho phép.'|| CHR(13) || CHR(10) ||
'- giá trị 1: cho phép.'|| CHR(13) || CHR(10) ||
'- giá trị 2: hỏi bạn có muốn trả kết quả không, nếu có thì cho trả bình thường. Nếu không thì không cho trả.'|| CHR(13) || CHR(10) ||
'- giá trị 3: Không cho phép trả kết quả khi chưa đủ kết quả các chỉ số được thiết lập chỉ số máy theo máy trả kết quả xét nghiệm hoặc các chỉ số không ánh xạ với chỉ số máy.'
WHERE KEY = 'LIS.SAMPLE__IS_ALLOW_SAVE_WHEN_NOT_FULL_VALUES';