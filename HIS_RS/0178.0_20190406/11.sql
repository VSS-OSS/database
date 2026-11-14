--Lưu ý quan trọng

--Nếu là bệnh viện trung ương cần thơ thì không chạy script này

--Nếu là bệnh viện khác thì chạy

--Script thực hiện update null 2 cột theo yêu cầu của tiếncb

update his_icd set IS_REQUIRE_CAUSE = null where IS_REQUIRE_CAUSE is not null;
update his_icd set IS_CAUSE = null where IS_CAUSE is not null;
