select count(1) from his_transaction; --3560
select count(1) from his_bill; --2335
select count(1) from his_deposit; --923
select count(1) from his_repay; --296
select count(1) from (select transaction_id from his_bill union select transaction_id from his_deposit 
union select transaction_id from his_repay); --3554 so nay phai = so luong transaction

--3 cau query duoi neu = 0 la du lieu ok
--kiem tra duplicate transaction_id, neu co duplicate thi kiem tra lai unique constraint.
select distinct(transaction_id), count(1) from his_bill a group by transaction_id having count(1) > 1; --0
select distinct(transaction_id), count(1) from his_deposit a group by transaction_id having count(1) > 1; --0
select distinct(transaction_id), count(1) from his_repay a group by transaction_id having count(1) > 1; --0

--delete from  his_transaction where id in (
--select id from his_transaction 
--minus
--(
--select transaction_id from his_bill
--union
--select transaction_id from his_deposit
--union
--select transaction_id from his_repay
--));

--UPDATE DU LIEU KC_AMOUNT
SELECT DISTINCT(IS_TRANSFER_ACCOUNTING) FROM HIS_BILL;
SELECT COUNT(1) FROM HIS_BILL WHERE IS_TRANSFER_ACCOUNTING = 1; --SO LUONG SE UPDATE = 155

UPDATE HIS_TRANSACTION A SET A.KC_AMOUNT = A.AMOUNT WHERE EXISTS (SELECT 1 FROM HIS_BILL B WHERE A.ID = B.TRANSACTION_ID
AND B.IS_TRANSFER_ACCOUNTING = 1);