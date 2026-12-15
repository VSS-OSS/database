-- TKT-187 - BV Da khoa tinh Thai Binh: ma chi so sieu am dai hon 20 ky tu luu khong duoc.
-- MA_CHI_SO cua XML4 (QD 130) cho phep 255 ky tu; dich vu chua co trong QD 1227/7603 phai khai
-- ma la ten viet tat lien khong dau nen vuot 20. XML4 lay thang SUIM_INDEX_CODE, khong cat bot.
-- Chi noi rong cot san co: du lieu cu giu nguyen, chay lai nhieu lan khong loi.
-- Chay script nay TRUOC khi cap nhat ung dung: cap nhat DLL truoc ma chua noi cot thi
-- nguoi dung nhap ma dai se loi ORA-12899.

ALTER TABLE HIS_SUIM_INDEX MODIFY (SUIM_INDEX_CODE VARCHAR2(255 BYTE));
