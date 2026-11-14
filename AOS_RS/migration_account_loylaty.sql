begin

    FOR i IN 1..420 LOOP
        insert into aos_account (balance, account_type_id, people_code, first_name, last_name, dob, is_has_not_day_dob, gender_id, gender_name, cmnd_number, cmnd_date, cmnd_place, email, phone, address, cmnd_expiry_date, is_cmnd_indefinite)
        select 0, 10, acc.people_code, acc.first_name, acc.last_name, acc.dob, acc.is_has_not_day_dob, acc.gender_id, acc.gender_name, acc.cmnd_number, acc.cmnd_date, acc.cmnd_place, acc.email, acc.phone, acc.address, acc.cmnd_expiry_date, acc.is_cmnd_indefinite
        from (
            
        with account as (
            select acc.*,
            row_number() over (partition by acc.people_code order by acc.account_type_id desc) as row_num
            from aos_account acc where acc.people_code is not null and acc.account_type_id <= 10 and acc.is_anonymous is null
        )
            
        select * from account where row_num = 1 and account_type_id <> 10 order by people_code fetch first 1000 rows only) acc ;
        COMMIT;
    END LOOP;    
end;