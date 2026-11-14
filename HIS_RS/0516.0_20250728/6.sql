INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.QD_130_BYT.SORT_MA_THE_BHYT', '0', 
'1: Sắp xếp danh sách thẻ bhyt theo thứ tự thẻ cuối cùng lên trước (lưu ý các cột giá trị thẻ từ, giá trị thẻ đến, thời hạn 5 năm, miễn cùng chi trả cũng phải theo thứ tự đúng của mã thẻ)'|| CHR(13) || CHR(10) ||
'khác 1: không sắp xếp', '01179',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.SORT_MA_THE_BHYT');
COMMIT;