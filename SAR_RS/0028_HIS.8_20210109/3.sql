Insert into SAR_PRINT_TYPE (PRINT_TYPE_CODE,FILE_PATTERN,PRINT_TYPE_NAME, EMR_DOCUMENT_TYPE_CODE, PRINT_LOG_ENABLE, GEN_SIGNATURE_ENABLE) select 'Mps000423','BieuMauPhieuYeuCauXetNghiemHuyetHoc___','Phiếu yêu cầu xét nghiệm Huyết học', '21', 1, 1 from dual where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000423');

Insert into SAR_PRINT_TYPE (PRINT_TYPE_CODE,FILE_PATTERN,PRINT_TYPE_NAME, EMR_DOCUMENT_TYPE_CODE, PRINT_LOG_ENABLE, GEN_SIGNATURE_ENABLE) select 'Mps000424','BieuMauPhieuYeuCauXetNghiemViSinh___','Phiếu yêu cầu xét nghiệm Vi sinh', '21', 1, 1 from dual where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000424');

Insert into SAR_PRINT_TYPE (PRINT_TYPE_CODE,FILE_PATTERN,PRINT_TYPE_NAME, EMR_DOCUMENT_TYPE_CODE, PRINT_LOG_ENABLE, GEN_SIGNATURE_ENABLE) select 'Mps000425','BieuMauPhieuYeuCauXetNghiemMienDich___','Phiếu yêu cầu xét nghiệm Miễn dịch', '21', 1, 1 from dual where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000425');

Insert into SAR_PRINT_TYPE (PRINT_TYPE_CODE,FILE_PATTERN,PRINT_TYPE_NAME, EMR_DOCUMENT_TYPE_CODE, PRINT_LOG_ENABLE, GEN_SIGNATURE_ENABLE) select 'Mps000426','BieuMauPhieuYeuCauXetNghiemSinhHoa___','Phiếu yêu cầu xét nghiệm Sinh hóa' , '21', 1, 1 from dual where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000426');

COMMIT;