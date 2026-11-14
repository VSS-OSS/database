--sua dieu kien loc
update sar_rety_fofi set json_output ='"INPUT_DATA_ID_TIME_TYPE":{0},"TIME_TYPE_DATA":"Kết thúc,Ra viện,Vào viện,Chỉ định,Giám định BHYT,Khóa viện phí,Thanh toán,Kết thúc y lệnh","TT_LIMIT_CODE":"002,003,004,005,006,007,008"'  where report_Type_id=(select id from sar_report_type where report_type_code='MRS00662') and json_output like '%INPUT_DATA_ID_TIME_TYPE%';
commit;