update his_config set key = 'HIS.Desktop.Plugins.AssignPrescription.BlockingInteractiveGrade', description = 'Điền giá trị là mức tương tác thuốc sẽ bị chặn khi kê đơn. Các mức tương tác nhỏ hơn sẽ cảnh báo',
default_value = null  where key = 'HIS.Desktop.Plugins.AssignPrescription.IsBlockWhileAcinByMedicineType';

commit;