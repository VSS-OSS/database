using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace IMSys.DbConfig.HIS_RS
{
    public class HIS_ADR
    {
        public const short SERIOUS_LEVEL__TuVong = (short)1;
        public const short SERIOUS_LEVEL__NGuyCoTuVong = (short)2;
        public const short SERIOUS_LEVEL__NhapVienKeoDai = (short)3;
        public const short SERIOUS_LEVEL__TanTatVinhVien = (short)4;
        public const short SERIOUS_LEVEL__DiTatThai = (short)5;
        public const short SERIOUS_LEVEL__KhongNghiemTrong = (short)6;

        public const long ADR_RESULT_ID__TuVongDoADR = (long)1;
        public const long ADR_RESULT_ID__TuVongKhongDoADR = (long)2;
        public const long ADR_RESULT_ID__ChuaHoiPhuc = (long)3;
        public const long ADR_RESULT_ID__DangHoiPhuc = (long)4;
        public const long ADR_RESULT_ID__HoiPhucCoDiChung = (long)5;
        public const long ADR_RESULT_ID__HoiPhucKhongCoDiChung = (long)6;
        public const long ADR_RESULT_ID__KhongRo = (long)7;

        public const long RELATIONSHIP_ID__ChacChan = (long)1;
        public const long RELATIONSHIP_ID__CoKhaNang = (long)2;
        public const long RELATIONSHIP_ID__CoThe = (long)3;
        public const long RELATIONSHIP_ID__KhongChacChan = (long)4;
        public const long RELATIONSHIP_ID__ChuaPhan = (long)5;
        public const long RELATIONSHIP_ID__KhongThePhanLoai = (long)6;
        public const long RELATIONSHIP_ID__Khac = (long)7;


        public const long EXPERTISE_STANDER_ID__WHO = (long)1;
        public const long EXPERTISE_STANDER_ID__NARANJO = (long)2;
        public const long EXPERTISE_STANDER_ID__OTHER = (long)3;
    }
}
