using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace IMSys.DbConfig.HGD_RS
{
    public class HGD_TRASH_PROCESS
    {
        /// <summary>
        /// Dịch vụ thu gom rác tại nhà
        /// </summary>
        public const long ID__DVTN = (long)1;
        /// <summary>
        /// Đưa rác đến nơi thu gom
        /// </summary>
        public const long ID__DNTG = (long)2;
        /// <summary>
        /// Tự xử lý (chôn lấp, ủ làm phân bón, đốt...)
        /// </summary>
        public const long ID__TXL = (long)3;
        /// <summary>
        /// Vứt bỏ ở đâu đó
        /// </summary>
        public const long ID__VB = (long)4;
        /// <summary>
        /// Thu gom phế liệu, diệt bọ gậy
        /// </summary>
        public const long ID__TGR = (long)5;
        /// <summary>
        /// Khác
        /// </summary>
        public const long ID__K = (long)6;
    }
}
