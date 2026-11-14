update SAR_PRINT_TYPE set FILE_PATTERN = 'Mps000261__BangKeTongHopNgoaiTruVienPhiHaoPhiTruBHYTHaoPhi', PRINT_TYPE_NAME = 'Tổng hợp ngoại trú viện phí hao phí' where PRINT_TYPE_CODE = 'Mps000261';

Insert into SAR_PRINT_TYPE (PRINT_TYPE_CODE,FILE_PATTERN,PRINT_TYPE_NAME,IS_NO_GROUP) values ('Mps000262','Mps000262__BangKeTongHopNoiTruBHYTHaoPhi','Tổng hợp nội trú BHYT hao phí',null);

Insert into SAR_PRINT_TYPE (PRINT_TYPE_CODE,FILE_PATTERN,PRINT_TYPE_NAME,IS_NO_GROUP) values ('Mps000263','Mps000263__BangKeTongHopNoiTruVienPhiHaoPhi','Tổng hợp nội trú Viện phí hao phí',null);

update SAR_PRINT_TYPE set FILE_PATTERN = 'Mps000260__BangKeTongHopNgoaiTruBHYTHaoPhiTruBHYTHaoPhi', PRINT_TYPE_NAME = 'Tổng hợp ngoại trú BHYT hao phí' where PRINT_TYPE_CODE = 'Mps000260';

update SAR_PRINT_TYPE set FILE_PATTERN = 'Mps000261__BangKeTongHopNgoaiTruVienPhiHaoPhiTruBHYTHaoPhi', PRINT_TYPE_NAME = 'Tổng hợp ngoại trú viện phí hao phí' where PRINT_TYPE_CODE = 'Mps000261';