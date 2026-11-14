--chay tay tung cau lenh

-- Add/modify columns 
alter table HIS_SERE_SERV_EXT add execute_time number(14);
-- Add comments to the columns 
comment on column HIS_SERE_SERV_EXT.execute_time
  is 'Thoi gian thuc hien';
  
UPDATE HIS_SERE_SERV_EXT A SET A.EXECUTE_TIME = (SELECT B.EXECUTE_TIME FROM HIS_SERE_SERV B WHERE B.ID = A.SERE_SERV_ID)
WHERE A.EXECUTE_TIME IS NULL
AND EXISTS (SELECT 1 FROM HIS_SERE_SERV B WHERE B.ID = A.SERE_SERV_ID AND B.EXECUTE_TIME IS NOT NULL);

INSERT INTO HIS_SERE_SERV_EXT (SERE_SERV_ID,EXECUTE_TIME)
SELECT A.ID,A.EXECUTE_TIME FROM HIS_SERE_SERV A
WHERE A.EXECUTE_TIME IS NOT NULL
AND NOT EXISTS (SELECT 1 FROM HIS_SERE_SERV_EXT B WHERE A.ID = B.SERE_SERV_ID);

delete from his_room_type_module where module_link in ('HIS.Desktop.Plugins.HisExamServiceTypeList','HIS.Desktop.Plugins.HisSuimServiceType','HIS.Desktop.Plugins.HisFuexServiceType','HIS.Desktop.Plugins.HisSurgServiceType','HIS.Desktop.Plugins.HisDiimServiceType','HIS.Desktop.Plugins.HisSerPaanSerType','HIS.Desktop.Plugins.HisBedServiceType','HIS.Desktop.Plugins.HisOtherServiceType','HIS.Desktop.Plugins.HisEndoServiceType','HIS.Desktop.Plugins.HisMisuServiceType','HIS.Desktop.Plugins.HisTestServiceType','HIS.Desktop.Plugins.HisRehaServiceTypeList','HIS.Desktop.Plugins.ServiceHeinBHYT','HIS.Desktop.Plugins.HisHeinServiceBhyt','HIS.Desktop.Plugins.ExpMestDepaList','HIS.Desktop.Plugins.DepaExpMestList','HIS.Desktop.Plugins.HisManuImportMestMedicine','HIS.Desktop.Plugins.HisSaleExpMestList','HIS.Desktop.Plugins.HisPrescriptionList','HIS.Desktop.Plugins.ChmsExpMestList','HIS.Desktop.Plugins.ChmsImpMestList','HIS.Desktop.Plugins.AllocateExpeExpMestCreate','HIS.Desktop.Plugins.AllocateLostExpMestCreate','HIS.Desktop.Plugins.AllocateLiquExpMestCreate','HIS.Desktop.Plugins.MestPatySub','HIS.Desktop.Plugins.HisPatientTypeSub','HIS.Desktop.Plugins.HisMediPartList','HIS.Desktop.Plugins.FunctionRoomType','HIS.Desktop.Plugins.SampleRoomPartialKXN');

delete from his_config where key in ('EXE.HIS_TREATMENT_END_TYPE.TREATMENT_END_TYPE_CODE.APPOINTMENT','EXE.HIS_TREATMENT_END_TYPE.TREATMENT_END_TYPE_CODE.DEATH','EXE.HIS_TREATMENT_END_TYPE.TREATMENT_END_TYPE_CODE.ESC','EXE.HIS_TREATMENT_END_TYPE.TREATMENT_END_TYPE_CODE.LEAVE','EXE.HIS_TREATMENT_END_TYPE.TREATMENT_END_TYPE_CODE.OTHER','EXE.HIS_TREATMENT_END_TYPE.TREATMENT_END_TYPE_CODE.P_LEAVE','EXE.HIS_TREATMENT_END_TYPE.TREATMENT_END_TYPE_CODE.TRAN_DEPARTMENT','EXE.HIS_TREATMENT_END_TYPE.TREATMENT_END_TYPE_CODE.TRAN_PATI','EXE.HIS_TREATMENT_RESULT.TREATMENT_RESULT_CODE.CONSTANT','EXE.HIS_TREATMENT_RESULT.TREATMENT_RESULT_CODE.CURED','EXE.HIS_TREATMENT_RESULT.TREATMENT_RESULT_CODE.DEATH','EXE.HIS_TREATMENT_RESULT.TREATMENT_RESULT_CODE.HEAVIER','EXE.HIS_TREATMENT_RESULT.TREATMENT_RESULT_CODE.REDUCE','EXE.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.IS_HEIN','EXE.ASSING_SERVICE_MERGER.IS_LOAD_INGREDIENT_NAME','MOS.ORGANIZATION_NAME','MOS.PARENT_ORGANIZATION_NAME','MRS.ORGANIZATION_NAME','MRS.PARENT_ORGANIZATION_NAME');

begin
  sys.dbms_scheduler.disable(name => 'HIS_RS.J_UPDATE_MEST_AVAILABLE');
end;
/

UPDATE HIS_PATIENT_TYPE_ALTER A
SET A.DEPARTMENT_TRAN_ID = (SELECT B.ID FROM HIS_DEPARTMENT_TRAN B WHERE B.TREATMENT_ID = A.TREATMENT_ID FETCH FIRST ROW ONLY)
WHERE DEPARTMENT_TRAN_ID = 0;

alter table HIS_PATIENT_TYPE_ALTER
  add constraint HIS_PATIENT_TYPE_ALTER_FK1 foreign key (DEPARTMENT_TRAN_ID)
  references his_department_tran (ID);