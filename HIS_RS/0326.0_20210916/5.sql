UPDATE HIS_CONFIG SET
KEY ='HIS.Desktop.Plugins.EmrDocument.IsPrintMerge',
DESCRIPTION = 'Cấu hình có view và in gộp văn bản của tờ điều trị, phiếu chăm sóc, truyền dịch hay không.'|| CHR(13) || CHR(10) || 
'Đăt 1: có' || CHR(13) || CHR(10) ||  
'Khác: không'
WHERE
KEY ='HIS.Desktop.Plugins.Tracking.IsPrintMerge';

DELETE FROM HIS_CONFIG WHERE KEY ='HIS.Desktop.Plugins.Care.IsPrintMerge';
COMMIT;

