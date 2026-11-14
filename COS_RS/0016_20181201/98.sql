--Chạy script này để update dữ liệu phát hành thẻ cũ

--Cập nhật các thẻ không có đơn vị phát hành (thẻ cũ) về hết Onelink
update cos_card set issue_branch_code = '000001', issue_branch_name = 'OneLink' where card_stt_id = 3 and issue_branch_code is null;


--Cập nhật people theo thẻ
update cos_people a set a.branch_code = (select b.issue_branch_code from cos_card b where a.id = b.people_id fetch first row only)
where exists (select 1 from cos_card b where a.id = b.people_id and b.issue_branch_code is not null);
update cos_people a set a.branch_name = (select b.issue_branch_name from cos_card b where a.id = b.people_id fetch first row only)
where exists (select 1 from cos_card b where a.id = b.people_id and b.issue_branch_name is not null);