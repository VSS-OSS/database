alter table "HIS_RS"."HIS_TRANSACTION_PAYFORM" add constraint HIS_TRANSACTION_PAYFORM_FK1 foreign key("TRANSACTION_ID") references "HIS_TRANSACTION"("ID");
alter table "HIS_RS"."HIS_TRANSACTION_PAYFORM" add constraint HIS_TRANSACTION_PAYFORM_FK2 foreign key("PAY_FORM_ID") references "HIS_PAY_FORM"("ID");
alter table "HIS_RS"."HIS_TRANSACTION_PAYFORM" add constraint HIS_TRANSACTION_PAYFORM_FK3 foreign key("BANK_ID") references "HIS_BANK"("ID");
alter table "HIS_RS"."HIS_TRANSACTION_PAYFORM" add constraint HIS_TRANSACTION_PAYFORM_FK4 foreign key("CURRENCY_ID") references "HIS_CURRENCY"("ID");