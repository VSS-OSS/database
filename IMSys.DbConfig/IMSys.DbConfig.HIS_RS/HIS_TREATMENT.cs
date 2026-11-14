namespace IMSys.DbConfig.HIS_RS
{
    public class HIS_TREATMENT
    {
        public const short TRANSFER_IN_CMKT__DT = (short)1;
        public const short TRANSFER_IN_CMKT__TT = (short)2;

        public const long XML4210_RESULT__CREATE_FILE_SUCCESS = (long)1;
        public const long XML4210_RESULT__CREATE_FILE_FAIL = (long)2;
        public const long XML4210_RESULT__DOWN_FILE_SUCCESS = (long)3;
        public const long XML4210_RESULT__DOWN_FILE_FAIL = (long)4;


        public const long COLLINEAR_XML4210_RESULT__CREATE_FILE_SUCCESS = (long)1;
        public const long COLLINEAR_XML4210_RESULT__CREATE_FILE_FAIL = (long)2;
        public const long COLLINEAR_XML4210_RESULT__DOWN_FILE_SUCCESS = (long)3;
        public const long COLLINEAR_XML4210_RESULT__DOWN_FILE_FAIL = (long)4;


        public const long APPROVAL_STORE_STT_ID__CHOT = (long)1;
        public const long APPROVAL_STORE_STT_ID__TU_CHOI = (long)2;
        //Trang thai trung gian cua luong duyet 2 buoc (khi MOS.HIS_TREATMENT.IS_AUTO_APPROVAL_STORE khac 1): Dat -> Dang xu ly (3) -> Duyet (CHOT=1)
        public const long APPROVAL_STORE_STT_ID__DANG_XU_LY = (long)3;

        public const long DEATH_SYNC_TYPE__NOT_SYNC = (long)1;
        public const long DEATH_SYNC_TYPE__SYNC_SUCCESSFUL = (long)2;
        public const long DEATH_SYNC_TYPE__SYNC_FAILED = (long)3;
    }
}
