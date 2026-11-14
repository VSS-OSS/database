ALTER TABLE THE_BRANCH 
ADD (BANK_MERCHANT_CODE VARCHAR2(8) );

COMMENT ON COLUMN THE_BRANCH.BANK_MERCHANT_CODE IS 'Ma duoc su dung khi gui api thanh toan sang ngan hang';


