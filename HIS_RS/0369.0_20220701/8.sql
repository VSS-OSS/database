INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('MOS.EXP_MEST.IS_REASON_REQUIRED','0',
'Bắt buộc nhập lý do xuất'|| CHR(13) || CHR(10) ||
'- 0: Không bắt buộc' || CHR(13) || CHR(10) ||
'- 1: Bắt buộc',
'');
commit;
