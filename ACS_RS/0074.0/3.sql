-- Dong bo tu SVN Database ACS_RS/0074.0_20261205/1.sql (r13192, dieplv1, Dec 05)
-- 60759: Quyen nut huy duyet, huy thuc xuat, huy thuc nhap phieu cua thang da qua (MOS: HisMediStockCFG.ControlCode_CancelPastMonthSlip)
-- Chay tren ACS_RS (khong chay bang ket noi HIS_RS)
INSERT INTO ACS_CONTROL (CONTROL_CODE, CONTROL_NAME, APPLICATION_ID)
SELECT 'HIS000066', N'Hủy duyệt, hủy thực xuất, hủy thực nhập phiếu của tháng đã qua',
       (SELECT ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS')
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ACS_CONTROL WHERE CONTROL_CODE = 'HIS000066');

COMMIT;
