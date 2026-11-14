--script cua ninhdd

insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00623','Điện tim','DT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00623' and category_code='DT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00623','Siêu âm','SA' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00623' and category_code='SA');

--thêm nhóm vận chuyển cho báo cáo 602
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00602','Vận chuyển','VC' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00602' and category_code='VC');


--script cua ngocnt
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.AssignPrescription.IsDefaultTracking','1','Có mặc định chọn tờ điều trị ở màn hình kê đơn/chỉ định hay ko
1: Có
0: Không');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.SYNC_YDT__VITAMIN_A__EXECUTE_TIME_DIFF','60','Cấu hình thời gian(tính bằng phút) các lượt uống vitamin A đã hoàn thành được phép đẩy lên YDT');
update his_config set description = '1: Bắt buộc bệnh nhân điều trị nội trú/điều trị ngoại trú phải lĩnh hết thuốc trước khi ra khỏi khoa. 2: Chỉ bắt buộc với BN điều trị nội trú. Giá trị khác: Không bắt buộc' where key = 'MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_OUT_OF_DEPARTMENT_WITH_STAY_IN_PATIENT';
update his_config set description = '1: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú. 2: Chỉ bắt buộc với BN điều trị nội trú. Giá trị khác: Không bắt buộc' where key = 'MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_FINISHING_WITH_STAY_IN_PATIENT';