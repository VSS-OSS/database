WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_SERE_SERV.CALC_1_EXAM_FOR_IN_PATIENT', '0', '1: Chỉ tính tiền 1 công khám đầu tiên đối với bệnh nhân BHYT nhập viện nội trú. Khác 1: Vẫn tính tiền tất cả các công khám như bệnh nhân khám');