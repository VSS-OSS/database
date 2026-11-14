========================================================================
BAN 1.39.0 - THANH TOAN CHUYEN KHOAN QR VPG (SHB) - THI DIEM VAN MIEU
Ngay: 11/11/2026
Code : F:\DATA_CODE\BackEnd\VTQ\1.39.0x64          (ca thu muc site, chep de len site VTQ.API live)
DB   : F:\DATA_CODE\BE RELEASE SVN\DATABASE\VTQ_RS\0037.0_11112026   (thu muc nay)
Source: F:\DATA_CODE\BE RELEASE SVN\IMSys\RELEASE\VTQ
Tai lieu: VTQ\docs\HuongDan_VPG_GD1.md, VTQ\docs\HuongDan_VPG_GD3_GD5.md; dac ta VPG_API_SPEC.md 1.3
========================================================================

DA CHAY THU TREN dev201 (vtqtest) - DAT:
- Ve le, ve doan, combo, ve dich vu: tao QR -> khach tra -> xuat ve; goi lai khong xuat trung; huy QR;
  QR het han; tien ve muon; lech tien; tat khan; job doi soat; danh sach + hoan tien.
- 11/11 voi VPG CHINH THUC (tien that): don 26, 5.000d - quet QR bang app ngan hang -> VPG goi
  callback ve ~5 giay -> xuat ve dich vu GX00000172. Toan tuyen DAT.

1. 1.39.0x64 = 1.38.1x64 + 10 DLL + 6 key Web.config
------------------------------------------------------------------------
Gom 3 phan, deu da co tren live theo goi rieng (56640, poolrace) HOAC moi (VPG):
  VPG (moi, ban DANG CHAY tren dev201):
    bin\VTQ.Vpg.dll  (file moi)                         10687FEEA7AEBABD13C69B446B9F66F26F3D63B04FB6E4EB9CFEFBC3C2169AC3
    bin\VTQ.SDO.dll                                     CD736853EC45080BC8501B1CA4E040B1A19A84156944C390758DDA6AFDDF0948
    bin\VTQ.QuartzScheduler.dll                         847462E78084018C786F6FE5ACDA404BFC33581A2F52F6A71FBF1C53CC8DEC95
    bin\DLL\BusinessManager\VTQ.BusinessManager.VtqService.dll           BD1C8EC301CEFECBC3A102D04E5F78EAEAA4A01015CF5C9C0B4C0100C9809B60
    bin\DLL\ApiController\VTQ.API.Controller.VtqTicketController.dll     22E00F317F5D8B952F93F5EBDDEFC43E1F24BD5398A8A102652CA2B3CF4CDAAE
  Viec 56640 (goi deploy_PROD_56640, 20/10 - cung ban voi 1.50.0x64):
    bin\VTQ.Filter.dll                                  A1C4D4CB9466BAE5024B095E61260955AA424AAD85D68B9F7F9F279FE005DE95
    bin\DLL\ApiController\VTQ.API.Controller.VtqServiceController.dll    BA622402D7F5BCE20A9ED6E6868002DF9207F499C71631A478DFCF02B2C29372
    bin\DLL\GetManager\VTQ.GetManager.VtqTicket.dll                      88D02443A69686C3CFBB06CC9B2A95EF8ADBC2647884CBF4621E3EAD48B6207E
    bin\DLL\GetManager\VTQ.GetManager.VtqService.dll                     EB195CD2EBADA35D04C33C1D32DC4FBC9A6A19AE24F64F8F35C40F1B0FF10622
  Chong tranh ma ve (goi deploy_PROD_poolrace 09/11, PHUONG AN A - da co code VPG cho ve le/doan/combo):
    bin\DLL\BusinessManager\VTQ.BusinessManager.VtqTicket.dll            A6EA18E832F1DF6410314502238AEB2F961A2E81EC7FBBE46CC14D551010CBCE
  Web.config: 1.38.1 + 6 key VTQ.Vpg.* / API.Scheduler.VpgReconcileJob (cuoi <appSettings>). KHONG chua khoa.
  App_Data\vpg_prod.secret (file moi): khoa VPG chinh thuc - xem muc 3.

Da kiem (11/11): JIT toan bo 125 DLL VTQ.* / IMSys.* cua 1.39.0x64\bin: 18.164 ham, 0 loi (1.38.1: 0 loi).
Viec 56640 + poolrace nam trong 1.39 de chep ca thu muc khong lam mat 2 goi da len live.
QuartzScheduler.dll (API) mang theo ban sua "&amp;" bien lai (06/11) - giong service Scheduler live.
Service VTQ_SCHEDULER_Worker: KHONG dong toi. Job doi soat VPG chay trong API.
Web tmw (trang "Giao dich chuyen khoan QR", QR khi ban tren web): chua co trong ban nay.

2. FILE THU MUC NAY (DB)
------------------------------------------------------------------------
00_KiemTra_truoc.sql                  chi SELECT - kiem tra truoc
01_tao_bang_VPG.sql                   3 bang moi (chay trong gio duoc), QR TAT toan cuc
02_index_VTQ_PAYMENT_VTQ_TICKET.sql   3 index tren bang lon - NGOAI GIO BAN VE
03_BAT_QR_VanMieu.sql                 bat QR cho Van Mieu 00000001
04_TAT_KHAN.sql                       tat QR toan bo (<= 30 giay, khong restart)
05_TheoDoi.sql                        theo doi don (chi SELECT)
99_ROLLBACK.sql                       go DB (chi khi bat buoc)

3. FILE KHOA - DA CO SAN TRONG 1.39.0x64\App_Data\vpg_prod.secret
------------------------------------------------------------------------
Web.config: VTQ.Vpg.SecretFile = App_Data\vpg_prod.secret (tinh tu thu muc site) -> chep ca thu muc
1.39.0x64 la khoa vao dung cho, nguoi trien khai KHONG phai tao them.
Noi dung: 2 dong ApiKey=... / WebhookSecret=... (64 ky tu moi khoa) = khoa VPG_API_SPEC.md Phu luc A.1
(App VTQ - Chinh thuc), chep tu file dev201 dang chay DAT.
IIS mac dinh CHAN truy cap web vao App_Data (da thu tren dev201: file .txt o goc site doc duoc 200,
cung file trong App_Data -> 404). Web.config khong go chan nay - KHONG them hiddenSegments/remove App_Data.
BAO MAT (theo quyet dinh dua khoa vao SVN 11/11):
- Ai doc duoc file nay gia duoc callback "da thanh toan" (xuat ve khong tra tien) -> gioi han quyen doc
  thu muc SVN BackEnd\VTQ; khong gui file/khoa qua nhom chat.
- Nghi lo khoa: chay 04_TAT_KHAN.sql, de nghi VPG cap khoa moi, thay 2 dong trong file, recycle app pool.
- Khong chep khoa vao Web.config.

4. YEU CAU MANG
------------------------------------------------------------------------
- Server API goi ra duoc https://vpg.onelink.vn (cong 443).
- VPG goi vao https://vtq.onelink.vn/api/VtqVpg/Callback tu IP 160.19.158.27 -> tuong lua/WAF phai cho phep.

5. THU TU TRIEN KHAI
------------------------------------------------------------------------
B1. DB: 00_KiemTra_truoc.sql. Cau B va D PHAI ra 0 dong; cau F PHAI thay 00000001 = Van Mieu - Quoc Tu Giam.
      Sai -> DUNG, gui ket qua cho dev.
B2. DB: 01_tao_bang_VPG.sql (luc nao cung duoc). Cuoi file: INDEX 13, SEQUENCE 2, TABLE 3, TRIGGER 2,
      VALID; VTQ_VPG_PLACE_CONFIG 1 dong '*' IS_ENABLED = 0.
B3. DB: 02_index_VTQ_PAYMENT_VTQ_TICKET.sql NGOAI GIO BAN VE.
B4. Chep thu muc 1.39.0x64 len server (chua de vao site). SO SANH voi site dang chay (chi doc, PowerShell),
    sua 2 duong dan o 2 dong dau:
      $live = 'D:\inetpub\VTQ.API'      # thu muc site VTQ.API dang chay
      $new  = 'D:\deploy\1.39.0x64'     # thu muc 1.39.0x64 vua chep len
      Get-ChildItem "$live\bin" -Recurse -File | % { $r = $_.FullName.Substring($live.Length + 5); $n = Join-Path "$new\bin" $r
        if (-not (Test-Path $n)) { "CHI CO TREN LIVE  $r" }
        elseif ((Get-FileHash $n).Hash -ne (Get-FileHash $_.FullName).Hash) { "KHAC  $r  (live $($_.LastWriteTime))" } }
      Get-ChildItem "$new\bin" -Recurse -File | % { $r = $_.FullName.Substring($new.Length + 5)
        if (-not (Test-Path (Join-Path "$live\bin" $r))) { "CHI CO O BAN MOI  $r" } }
      Compare-Object (Get-Content "$live\Web.config") (Get-Content "$new\Web.config") | % { "$($_.SideIndicator) $($_.InputObject.Trim())" }
    MONG DOI:
      - "KHAC" chi nam trong 10 file o muc 1. Neu live da co 56640 + poolrace thi chi con 4 file VPG
        (SDO, QuartzScheduler, BM.VtqService, Controller.VtqTicket) -> dung la live dang dung ban do.
      - "CHI CO O BAN MOI": chi VTQ.Vpg.dll.
      - Web.config: chi cac dong "=>" gom 1 ghi chu + 6 key VPG (+ 1 dong "=>" trong), khong co dong "<=".
      - Vd so voi 1.38.1x64 (da chay thu 11/11): KHAC 9 file + CHI CO O BAN MOI VTQ.Vpg.dll + 8 dong "=>".
      - Co file "KHAC" ngoai 10 file, hoac Web.config khac them dong nao -> DUNG, gui ket qua cho dev
        (chep de se mat thay doi dang chay tren live).
B5. File khoa: da co trong 1.39.0x64\App_Data\vpg_prod.secret (muc 3) - chi kiem tra file co mat.
B6. Sao luu ca thu muc site live (vd nen thanh VTQ.API_BAK_20261111.zip).
B7. Chep de noi dung 1.39.0x64 len thu muc site -> restart_iis.bat (hoac recycle app pool VTQ).

6. KIEM TRA SAU DEPLOY (QR van dang TAT)
------------------------------------------------------------------------
K1. POST https://vtq.onelink.vn/api/VtqVpg/GetConfig (khong token) -> 401 = da len (truoc la 404).
    GET  https://vtq.onelink.vn/App_Data/vpg_prod.secret -> PHAI 404 (khoa khong lo ra web).
    Bao dev khi xong B7 - dev tu kiem ca 2 tu ngoai.
K2. Log API, ~1 phut sau khi app khoi dong phai co dong:
      VPG: da nap cau hinh. BaseUri=https://vpg.onelink.vn, OrderPrefix=VTQL,
           CallbackUrl=https://vtq.onelink.vn/api/VtqVpg/Callback, CoWebhookSecret=True
    Thay "VPG: chua du cau hinh, tat thanh toan QR. Ly do: ..." -> thieu <site>\App_Data\vpg_prod.secret
    hoac app pool khong doc duoc -> sua roi recycle. (Trong luc do ban ve van binh thuong - VPG tu tat.)
K3. Ban thu binh thuong (tien mat + chuyen khoan kieu cu), soat ve, tra cuu HD ve DV: khong loi moi.

7. BAT THI DIEM VAN MIEU + GIAO DICH THAT DAU TIEN
------------------------------------------------------------------------
T1. DB: 03_BAT_QR_VanMieu.sql. Hieu luc <= 30 giay.
T2. Cai APK F:\APP-IVT\eta-flutter\build\app\outputs\flutter-apk\eta-20261111.apk tren may ban ve
    Van Mieu (mac dinh tro live).
T3. Ban 1 ve/dich vu re nhat, chon "Chuyen khoan" -> QR SHB dung so tien -> quet bang app ngan hang ->
    vai giay sau app bao da nhan tien, tu xuat ve va IN VE.
T4. 05_TheoDoi.sql cau 1: don moi nhat STATUS = ISSUED, PAID_SOURCE = CALLBACK, SHB_TRAN_ID co gia tri.
    Gui ket qua cho dev.
Van hanh: app cu va web van chuyen khoan kieu cu (IS_REQUIRED = 0). Hang ngay 05 cau 3 phai 0 dong.
dev201 va live dung CHUNG khoa VPG chinh thuc; ma don live VTQL..., dev201 VTQT...

8. TAT KHAN / ROLLBACK
------------------------------------------------------------------------
- Tat khan (uu tien): 04_TAT_KHAN.sql. <= 30 giay, khong restart. Don khach DA tra van xuat ve.
- Rollback code: chay 04 -> chep lai ban sao luu B6 -> xoa <site>\bin\VTQ.Vpg.dll va
  <site>\App_Data\vpg_prod.secret (chep de khong tu xoa file moi) -> restart_iis.bat.
- DB: 99_ROLLBACK.sql (da co don tien that thi KHONG xoa bang).
