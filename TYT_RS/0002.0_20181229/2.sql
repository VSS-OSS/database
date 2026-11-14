--chạy tay: bổ sung uk constraint tại 1 số bảng (chỉ có thể bị 1 lần) để logic dữ liệu được tốt hơn

--1: xử lý bảng TYT_HIV (bệnh nhân hiv)
ALTER TABLE TYT_HIV
ADD CONSTRAINT TYT_HIV_UK1 UNIQUE 
(
  BRANCH_CODE 
, PATIENT_CODE 
)
ENABLE;
-- nếu câu lệnh trên bị lỗi thì xóa dữ liệu rồi chạy lại: delete from TYT_HIV;

------------------

--2: xử lý bảng TYT_DEATH (bệnh nhân hiv)
ALTER TABLE TYT_DEATH
ADD CONSTRAINT TYT_DEATH_UK1 UNIQUE 
(
  BRANCH_CODE 
, PATIENT_CODE 
)
ENABLE;
-- nếu câu lệnh trên bị lỗi thì xóa dữ liệu rồi chạy lại: delete from TYT_DEATH;