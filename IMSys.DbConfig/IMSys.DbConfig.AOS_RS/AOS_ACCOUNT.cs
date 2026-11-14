using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace IMSys.DbConfig.AOS_RS
{
    public class AOS_ACCOUNT
    {
        /// <summary>
        /// Khoa do khach hang yeu cau nhung khong khoa ben ngan hang
        /// </summary>
        public const long LOCK_TYPE__ID_KHACH_HANG_INTERNAL = (long)1;

        /// <summary>
        /// Khoa do khach hang yeu cau va co khoa ben ngan hang
        /// </summary>
        public const long LOCK_TYPE__ID_KHACH_HANG_BANK = (long)2;

        /// <summary>
        /// Khoa do phat hanh lai va co khoa ben ngan hang (khoa vinh vien)
        /// </summary>
        public const long LOCK_TYPE__ID_PHAT_HANH_LAI = (long)3;


        public const long BANK_VALID_ID__VALID = (long)1;
        public const long BANK_VALID_ID__INVALID = (long)2;


        public readonly static long COMMISION_STT_ID__NEED_SYNC = (long)1;
        public readonly static long COMMISION_STT_ID__SYNC_SUCCESS = (long)2;
        public readonly static long COMMISION_STT_ID__TRANS_SUCCESS = (long)3;

    }
}
