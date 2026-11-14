--cập nhật thẻ bhyt vào bảng patient cho các bệnh nhân cũ để phục vụ đẩy lên hid
update his_patient a 
set a.tdl_hein_card_number = (select b.hein_card_number from his_patient_type_alter b where b.tdl_patient_id = a.id and 
b.hein_card_number is not null order by b.HEIN_CARD_TO_TIME desc fetch first row only)
where a.tdl_hein_card_number is null;