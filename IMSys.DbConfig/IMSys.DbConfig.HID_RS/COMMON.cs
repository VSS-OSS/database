using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace IMSys.DbConfig.HID_RS
{
    /// <summary>
    /// QUY DINH CHUNG VE NGU NGHIA
    /// __TRUE: tuc la neu gia tri = thi la DUNG, con khac hoac null thi la SAI. Cac ngu nghia khong theo quy tac nay thi su dung tu khoa khac.
    /// </summary>
    public class COMMON
    {
        public const short IS_ACTIVE__TRUE = IS_TRUE;
        public const short IS_ACTIVE__FALSE = IS_FALSE;

        internal const short IS_TRUE = (short)1;
        internal const short IS_FALSE = (short)0;
    }
}
