WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.SPLIT_STAR_MARK_PRESCRIPTION', '1', '1: Tách đơn thuốc/phiếu lĩnh thuốc dấu sao. Giá trị khác: Không tách', 'HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.ExpMestAggregate');