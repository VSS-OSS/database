INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.VCong.TutorialLink', 'https://vcong.vn/ords/r/vplus/tut/huong-dan-tao-yeu-cau-xu-ly-viec-tu-his', 
'link hướng dẫn tạo việc vcong', '01156',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.VCong.TutorialLink');
COMMIT;