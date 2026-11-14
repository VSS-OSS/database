using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace IMSys.DbConfig.HIS_RS
{
    public class HIS_EYE_SURGRY_DESC
    {
        //1: PT glocom, 2: PT mong; 3: PT duc thuy tinh the, 4: PT tai tao le quan, 5: PT sup mi, 6: TT laser yag, 7: TT mong mat
        public const long LOAI_PT_MAT__GLOCOM = (long)1;
        public const long LOAI_PT_MAT__PT_MONG = (long)2;
        public const long LOAI_PT_MAT__PT_TTT = (long)3;
        public const long LOAI_PT_MAT__PT_TAI_TAO_LE_QUAN = (long)4;
        public const long LOAI_PT_MAT__PT_SUP_MI = (long)5;
        public const long LOAI_PT_MAT__TT_LASER_YAG = (long)6;
        public const long LOAI_PT_MAT__TT_MONG_MAT = (long)7;
    }
}
