WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.BHYT.SET_ZERO_TO_2TH_SAME_SPECIALITY_EXAM_PRICE', '0', '1: Luôn tính giá 0 đồng đối với công khám thứ 2 trong ngày cùng chuyên khoa (cho dù có giá chênh lệch)');