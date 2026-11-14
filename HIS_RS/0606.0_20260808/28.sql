INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.BHYT.APPLY_OUT_PATIENT_OVER_ROUTE_PAID_RATIO', '',
'Với dịch vụ KHÁM ngoại trú của BN trái tuyến và tỉ lệ hưởng theo cấu hình < 100%, tính lại:'|| CHR(13) || CHR(10) ||
'• Phạm vi BHYT xét duyệt = 50% × thành tiền (dùng giá trần nếu giá trần thấp hơn giá dịch vụ)'|| CHR(13) || CHR(10) ||
'• BHYT chi trả = 50% × thành tiền × mức hưởng đúng tuyến của thẻ (80%/95%/100%)'|| CHR(13) || CHR(10) ||
'• HEIN_RATIO lưu DB = 50% × mức hưởng đúng tuyến (thẻ mã 4 → 40%), tức tỉ lệ thực tế đã dùng tính tiền nên luôn khớp HEIN_PRICE'|| CHR(13) || CHR(10) ||
'• BN cùng chi trả = phần còn lại của 50% xét duyệt'|| CHR(13) || CHR(10) ||
'Nếu tổng chi phí một lần KCB < 15% lương cơ sở (miễn cùng chi trả) thì mức hưởng tính là 100% → BHYT trả 50% × thành tiền, lưu tỉ lệ 50%.', '01365',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.BHYT.APPLY_OUT_PATIENT_OVER_ROUTE_PAID_RATIO');
COMMIT;