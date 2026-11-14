UPDATE HIS_BID_FORM
SET ID = CASE 
    WHEN BID_FORM_NAME = 'Đấu thầu rộng rãi' THEN 1
    WHEN BID_FORM_NAME = 'Đấu thầu hạn chế' THEN 2
    WHEN BID_FORM_NAME = 'Chỉ định thầu' THEN 3
    WHEN BID_FORM_NAME = 'Mua sắm trực tiếp' THEN 5
    WHEN BID_FORM_NAME = 'Mua sắm trực tuyến' THEN 9
    WHEN BID_FORM_NAME = 'Chào giá trực tuyến' THEN 8
    WHEN BID_FORM_NAME = 'Lựa chọn nhà thầu trong trường hợp đặc biệt' THEN 6
    WHEN BID_FORM_NAME = 'Đàm phán giá' THEN 7
END
WHERE BID_FORM_NAME IN (
    'Đấu thầu rộng rãi',
    'Đấu thầu hạn chế',
    'Chỉ định thầu',
    'Mua sắm trực tiếp',
    'Mua sắm trực tuyến',
    'Chào giá trực tuyến',
    'Lựa chọn nhà thầu trong trường hợp đặc biệt',
    'Đàm phán giá'
);