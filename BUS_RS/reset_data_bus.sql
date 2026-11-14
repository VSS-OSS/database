
delete bus_ticket t where 
exists (select 1 from bus_trip tr 
join bus_direction d on tr.direction_id = d.id
join bus_line l on d.line_id = l.id
where tr.start_date <= 20231127000000 and tr.id = t.tdl_trip_id);

delete bus_card_usage c where
exists (select 1 from bus_trip tr 
join bus_direction d on tr.direction_id = d.id
join bus_line l on d.line_id = l.id
where tr.start_date <= 20231127000000 and tr.id = c.trip_id );

delete bus_trip_pos p where 
exists (select 1 from bus_trip t 
join bus_direction d on t.direction_id = d.id
join bus_line l on d.line_id = l.id
where t.start_date <= 20231127000000 and t.id = p.trip_id );

delete bus_trip t where t.start_date <= 20231127000000;

delete bus_command_replace c where
exists (select 1 from bus_tran_command t 
join bus_line l on t.line_id = l.id
where c.tran_command_id = t.id and t.tran_date <= 20231127000000);

delete bus_tran_command t where t.tran_date <= 20231127000000 and t.replace_for_id is not null;

delete bus_tran_command t where t.tran_date <= 20231127000000 and t.replace_for_id is null;

delete bus_card_black_white;
delete bus_card_usage_log;
delete bus_ordinal;
delete bus_surveillance_log;
delete bus_ticket_log;
delete bus_ticket_store;
