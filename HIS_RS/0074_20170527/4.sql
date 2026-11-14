--UPDATE THEO YEU CAU CUA TIEN PHUC VU NGHIEP VU XUAT XML BHYT DUOC CHINH XAC

update his_medicine_type m
set m.register_number = (select b.HEIN_SERVICE_BHYT_CODE
from his_hein_service_bhyt b
join his_service s on s.hein_service_bhyt_id = b.id
where s.id = m.service_id);

select t.register_number, b.HEIN_SERVICE_BHYT_CODE
from his_medicine_type t
join his_service s on s.id = t.service_id
join his_hein_service_bhyt b on s.hein_service_bhyt_id = b.id
where t.register_number <> b.HEIN_SERVICE_BHYT_CODE;

update his_medicine m set
m.MEDICINE_REGISTER_NUMBER = (select t.REGISTER_NUMBER
from his_medicine_type t where t.id = m.medicine_type_id),
m.MEDICINE_BYT_NUM_ORDER = (select t.BYT_NUM_ORDER
from his_medicine_type t where t.id = m.medicine_type_id),
m.MEDICINE_TCY_NUM_ORDER = (select t.TCY_NUM_ORDER
from his_medicine_type t where t.id = m.medicine_type_id),
m.MEDICINE_IS_STAR_MARK = (select t.IS_STAR_MARK
from his_medicine_type t where t.id = m.medicine_type_id);