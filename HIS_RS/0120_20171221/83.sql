update his_exp_mest a set
a.req_room_id = (select b.request_room_id from his_service_req b where b.id = a.service_req_id fetch first row only),
a.req_department_id = (select b.request_department_id from his_service_req b where b.id = a.service_req_id fetch first row only)
where a.service_req_id is not null and a.req_room_id is null;

UPDATE HIS_MESSAGE SET MESSAGE_TEXT = 'Không đủ số lượng (xác định giá bán) để phục vụ yêu cầu' WHERE MESSAGE_CODE = 'PkgTakeMaterialBean_KhongDuSoLuong';
UPDATE HIS_MESSAGE SET MESSAGE_TEXT = 'Không đủ số lượng (xác định giá bán) để phục vụ yêu cầu' WHERE MESSAGE_CODE = 'PkgTakeMedicineBean_KhongDuSoLuong';