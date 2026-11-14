--chay tay: KIEM TRA LAI CAC ID CUA DBCONFIG. Neu co sự sai lệch thì báo khoakn xử lý

1. SELECT ID,BLOOD_ABO_CODE FROM HIS_BLOOD_ABO ORDER BY ID;
public const long ID__AB = (long)1;
public const long ID__O = (long)2;
public const long ID__A = (long)3;
public const long ID__B = (long)4;

2. SELECT ID,BLOOD_RH_CODE FROM HIS_BLOOD_RH ORDER BY ID;
public const long ID__CONG = (long)1;
public const long ID__TRU = (long)2;

3. SELECT ID,EXP_MEST_STT_NAME FROM HIS_EXP_MEST_STT ORDER BY ID;
public const long ID__DRAFT = (long)1;
public const long ID__REQUEST = (long)2;
public const long ID__REJECT = (long)3;
public const long ID__EXECUTE = (long)4;
public const long ID__DONE = (long)5;

3. SELECT ID,EXP_MEST_TYPE_NAME FROM HIS_EXP_MEST_TYPE ORDER BY ID;
public const long ID__DPK = (long)1;
public const long ID__HPKP = (long)2;
public const long ID__CK = (long)3;
public const long ID__TNCC = (long)4;
public const long ID__BCS = (long)5;
public const long ID__HCS = (long)6;
public const long ID__PL = (long)7;
public const long ID__BAN = (long)8;
public const long ID__DNT = (long)9;
public const long ID__KHAC = (long)10;
public const long ID__DTT = (long)11;
public const long ID__DM = (long)12;

4. SELECT ID,HEIN_SERVICE_TYPE_NAME FROM HIS_HEIN_SERVICE_TYPE ORDER BY ID;
public const long ID__CDHA = (long)1;
public const long ID__DVKTC = (long)2;
public const long ID__GI_NGT = (long)3;
public const long ID__GI_NT = (long)4;
public const long ID__KH = (long)5;
public const long ID__MAU = (long)6;
public const long ID__PTTT = (long)7;
public const long ID__TDCN = (long)8;
public const long ID__TH_NDM = (long)9;
public const long ID__TH_TDM = (long)10;
public const long ID__TH_TL = (long)11;
public const long ID__TH_UT = (long)12;
public const long ID__VC = (long)13;
public const long ID__VT_TT = (long)14;
public const long ID__VT_NDM = (long)15;
public const long ID__VT_TDM = (long)16;
public const long ID__VT_TL = (long)17;
public const long ID__XN = (long)18;

5. SELECT ID,IMP_MEST_STT_NAME FROM HIS_IMP_MEST_STT ORDER BY ID;
public const long ID__DRAFT = (long)1;
public const long ID__REQUEST = (long)2;
public const long ID__REJECT = (long)3;
public const long ID__APPROVAL = (long)4;
public const long ID__IMPORT = (long)5;

6. SELECT ID,IMP_MEST_TYPE_NAME FROM HIS_IMP_MEST_TYPE ORDER BY ID;
public const long ID__CK = (long)1;
public const long ID__NCC = (long)2;
public const long ID__TH = (long)3;
public const long ID__THT = (long)4;
public const long ID__KK = (long)5;
public const long ID__DK = (long)6;
public const long ID__KHAC = (long)7;
public const long ID__BCS = (long)8;
public const long ID__HCS = (long)9;
public const long ID__DNTTL = (long)10;
public const long ID__DTTTL = (long)11;
public const long ID__DMTL = (long)12;
public const long ID__HPTL = (long)13;
public const long ID__DQH = (long)14;

7. SELECT ID,MEDICINE_LINE_NAME FROM HIS_MEDICINE_LINE ORDER BY ID;
public const long ID__TTD = (long)1;
public const long ID__VT_YHCT = (long)2;
public const long ID__CP_YHCT = (long)3;

8. SELECT ID,PAY_FORM_NAME FROM HIS_PAY_FORM ORDER BY ID;
public const long ID__TM = (long)1;
public const long ID__CK = (long)2;
public const long ID__ALL = (long)3;

9. SELECT ID,ROOM_TYPE_NAME FROM HIS_ROOM_TYPE ORDER BY ID;
public const long ID__XL = (long)1;
public const long ID__KHO = (long)2;
public const long ID__TD = (long)3;
public const long ID__BUONG = (long)4;
public const long ID__LT = (long)5;
public const long ID__TN = (long)6;
public const long ID__BP = (long)7;

10. SELECT ID,SERVICE_REQ_STT_NAME FROM HIS_SERVICE_REQ_STT ORDER BY ID;
public const long ID__CXL = (long)1;
public const long ID__DXL = (long)2;
public const long ID__HT = (long)3;

11. SELECT ID,SERVICE_REQ_TYPE_NAME FROM HIS_SERVICE_REQ_TYPE ORDER BY ID;
public const long ID__KH = (long)1;
public const long ID__XN = (long)2;
public const long ID__CDHA = (long)3;
public const long ID__TT = (long)4;
public const long ID__TDCN = (long)5;
public const long ID__DON = (long)6;
public const long ID__G = (long)7;
public const long ID__NS = (long)8;
public const long ID__SA = (long)9;
public const long ID__PT = (long)10;
public const long ID__KHAC = (long)11;
public const long ID__PHCN = (long)12;
public const long ID__GPBL = (long)13;

12. SELECT ID,SERVICE_TYPE_NAME FROM HIS_SERVICE_TYPE ORDER BY ID;
public const long ID__KH = (long)1;
public const long ID__XN = (long)2;
public const long ID__CDHA = (long)3;
public const long ID__TT = (long)4;
public const long ID__TDCN = (long)5;
public const long ID__THUOC = (long)6;
public const long ID__VT = (long)7;
public const long ID__G = (long)8;
public const long ID__NS = (long)9;
public const long ID__SA = (long)10;
public const long ID__PT = (long)11;
public const long ID__KHAC = (long)12;
public const long ID__PHCN = (long)13;
public const long ID__MAU = (long)14;
public const long ID__GPBL = (long)15;

13. SELECT ID,TRANSACTION_TYPE_NAME FROM HIS_TRANSACTION_TYPE ORDER BY ID;
public const long ID__TU = (long)1;
public const long ID__HU = (long)2;
public const long ID__TT = (long)3;

14. SELECT ID,TREATMENT_END_TYPE_NAME FROM HIS_TREATMENT_END_TYPE ORDER BY ID;
public const long ID__CHET = (long)1;
public const long ID__CHUYEN = (long)2;
public const long ID__HEN = (long)3;
public const long ID__CTCV = (long)4;
public const long ID__KHAC = (long)5;
public const long ID__RAVIEN = (long)6;
public const long ID__TRON = (long)7;
public const long ID__XINRAVIEN = (long)8;

15. SELECT ID,TREATMENT_LOG_TYPE_NAME FROM HIS_TREATMENT_LOG_TYPE ORDER BY ID;
public const long ID__KDT = (long)1;
public const long ID__MKDT = (long)2;
public const long ID__KVP = (long)3;
public const long ID__MKVP = (long)4;
public const long ID__KBH = (long)5;
public const long ID__MKBH = (long)6;

16. SELECT ID,TREATMENT_RESULT_NAME FROM HIS_TREATMENT_RESULT ORDER BY ID;
public const long ID__KHOI = (long)1;
public const long ID__DO = (long)2;
public const long ID__KTD = (long)3;
public const long ID__NANG = (long)4;
public const long ID__CHET = (long)5;

17. SELECT ID,TREATMENT_TYPE_NAME FROM HIS_TREATMENT_TYPE ORDER BY ID;
public const long ID__KHAM = (long)1;
public const long ID__DTNGOAITRU = (long)2;
public const long ID__DTNOITRU = (long)3;



