INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.FastTrackingCreateByServiceReq', '',
'Dùng cho viện có nhiều phòng khám trên cùng một hồ sơ điều trị, cần mỗi phòng có tờ điều trị riêng.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'1: xác định tờ điều trị theo y lệnh khám đang mở. Y lệnh khám đã có tờ điều trị thì cập nhật đúng tờ đó; chưa có thì tạo tờ mới và gắn y lệnh khám đang mở vào tờ mới. Mỗi phòng khám có tờ điều trị riêng, không ghi đè lên tờ của phòng khác.' || CHR(13) || CHR(10) ||
'Không khai báo hoặc khác 1: giữ nguyên như hiện tại, coi cả hồ sơ điều trị chỉ có một tờ điều trị nên phòng khám sau sẽ cập nhật đè lên tờ của phòng khám trước.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Lưu ý:' || CHR(13) || CHR(10) ||
'- Bật cấu hình này làm số tờ điều trị trên mỗi hồ sơ tăng lên tương ứng số phòng khám.' || CHR(13) || CHR(10) ||
'- Không ảnh hưởng màn hình Tạo tờ điều trị và mẫu in Tờ điều trị Mps000062.',
'01404',
''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.FastTrackingCreateByServiceReq');
COMMIT;