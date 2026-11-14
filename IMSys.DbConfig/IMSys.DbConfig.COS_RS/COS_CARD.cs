using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace IMSys.DbConfig.COS_RS
{
    public class COS_CARD
    {
        public const long BANK_VALID_ID__VALID = (long)1;
        public const long BANK_VALID_ID__INVALID = (long)2;

        public const long PROFILE_STATUS__UPLOAD = (long)1;
        public const long PROFILE_STATUS__APPROVED = (long)2;
        public const long PROFILE_STATUS__REJECTED = (long)3;


        public readonly static long COMMISION_STT_ID__NEED_SYNC = (long)1;
        public readonly static long COMMISION_STT_ID__SYNC_SUCCESS = (long)2;
        public readonly static long COMMISION_STT_ID__TRANS_SUCCESS = (long)3;
    }
}
