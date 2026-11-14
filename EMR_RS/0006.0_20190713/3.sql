--chạy tay từng lệnh

WHENEVER SQLERROR EXIT FAILURE

ALTER TABLE EMR_SIGN 
DROP CONSTRAINT EMR_SIGN_FK3;

ALTER TABLE EMR_SIGN 
DROP COLUMN SIGNER_ID;

COMMENT ON COLUMN EMR_SIGN.LOGINNAME IS 'Can cu de lay ra signer';



--nếu lệnh này lỗi thì gọi khoakn hỗ trợ
--thêm UK để biến signer thành duy nhất (1 người chỉ có 1 chứng thư số)
ALTER TABLE EMR_SIGNER
ADD CONSTRAINT EMR_SIGNER_UK1 UNIQUE 
(
  LOGINNAME 
)
USING INDEX EMR_RS.EMR_SIGNER_INDEX1
ENABLE;
--nếu câu lệnh thêm unique constraint kia bị lỗi thì cần thực hiện xóa đi các chứng thư (signer) thừa
--select loginname, count(1) from emr_signer group by loginname having count(1) > 1;
--select * from emr_signer where loginname in ('huyennt','huyennt1','lentt','msyt_000005218','msyt_000009803','ngocnt','thaovtb','xuandv') order by loginname, id;
--delete from emr_signer where id in (144,462,541,142,386,161,388,82,14,461,302,341,345,387,392);


-------------------------------------------------------------------------



