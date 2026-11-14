insert into his_bhyt_whitelist (bhyt_whitelist_code) select 'HC3' from dual where not exists (select 1 from his_bhyt_whitelist where bhyt_whitelist_code = 'HC3');
commit;