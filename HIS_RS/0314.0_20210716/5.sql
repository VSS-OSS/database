UPDATE HIS_CONFIG  
SET DESCRIPTION = 'Số ngày tối đa cho phép bệnh nhân điều trị nội trú hoặc điều trị ban ngày được hưởng BHYT sau khi hết hạn thẻ (theo nghị định 146/2018)' 
WHERE KEY = 'MOS.BHYT.EXCEED_DAY_ALLOW_FOR_IN_PATIENT';
commit;