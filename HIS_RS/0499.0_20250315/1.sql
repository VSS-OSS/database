UPDATE HIS_CONFIG SET DESCRIPTION = 
'Có áp dụng công thức tính tiền công khám lần 2 trong ngày đối với các hồ sơ điều trị khác của BN hay không.'|| CHR(13) || CHR(10) ||
'0: không' || CHR(13) || CHR(10) ||
'1: có' || CHR(13) || CHR(10) ||
'2: Chỉ áp dụng với hồ sơ không phải cấp cứu(trường hợp cấp cứu)'
WHERE KEY = 'MOS.BHYT.CALC_2TH_EXAM_IN_DAY_FOR_OTHER_TREATMENT';
COMMIT;