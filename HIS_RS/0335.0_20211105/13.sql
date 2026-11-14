update his_room set default_drug_store_ids = to_char(default_drug_store_id), default_drug_store_id = NULL where default_drug_store_id is not null;

commit;