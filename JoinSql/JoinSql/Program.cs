using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;

namespace SqlScriptMerger
{
    class Program
    {
        static List<string> HIS_RSRemoveFileSqls = new List<string> { "0347.0_20220128\\5.sql", "0359.0_20220423\\35.sql", "0362.0_20220514\\7.sql", "0364.0_20220527\\8.sql", "0366.0_20220611\\8.sql",
        "0382.0_20221008\\7.sql","0384.0_20221021\\12.sql","0391.0_20221209\\8.sql","0407.2_20230605\\1.sql","0408.0_20230421\\3.sql","0410.1_20230531\\1.sql","0412.0_20230527\\10.sql",
        "0445.0_20240112\\4.sql","0451.0_20240316\\3.sql","0454.0_20240405\\8.sql","0455.0_20240412\\15.sql","0462.0_20240614\\3.sql","0489.0_20241228\\6.sql","0492.0_20250118\\14.sql",
        "0492.0_20250118\\16.sql","0500.0_20250322\\7.sql","0501.0_20250329\\1.sql","0518.0_20250809\\10.sql","0523.0_20250929\\11.sql","0484.0_20241122\\24.sql"};

        readonly static string removeSql = @"UPDATE HIS_TREATMENT
  SET DEATH_DOCUMENT_TYPE_CODE = 2 where UPPER(DEATH_DOCUMENT_TYPE) = 'CMND';";
        readonly static string removeSql2 = "WHENEVER SQLERROR EXIT FAILURE";
        readonly static string removeSql3 = @"UPDATE HIS_TREATMENT
  SET DEATH_DOCUMENT_TYPE_CODE = 1 where UPPER(DEATH_DOCUMENT_TYPE) = 'CCCD';";
        readonly static string removeSql4 = @"UPDATE HIS_HTU
SET HTU_CODE = LPAD(HIS_HTU_SEQ_3.NEXTVAL, 4, '0');";

        readonly static string ListRemoveFileSqls = "ListRemoveFile.txt";

        static void Main(string[] args)
        {
            // Nếu không truyền tham số, hỏi người dùng
            string baseFolder;
            string outputFile;
            DateTime? fromDate = new DateTime(DateTime.Now.Year - 3, 01, 01);

            if (args.Length < 2)
            {
                string strExeFilePath = System.Reflection.Assembly.GetExecutingAssembly().Location;
                //This will strip just the working path name:
                baseFolder = System.IO.Path.GetDirectoryName(strExeFilePath);
                string dbName = baseFolder.Split('\\').Last();
                outputFile = String.Format("{0}_Merged_All_{1}.sql", dbName, DateTime.Now.ToString("yyyyMMdd"));
            }
            else
            {
                baseFolder = args[0];
                string dbName = baseFolder.Split('\\').Last();
                outputFile = outputFile = String.Format("{0}_{1}_{2}.sql", dbName, args[1], DateTime.Now.ToString("yyyyMMdd"));
                if (args.Length >= 3)
                {
                    fromDate = ExtractDate("_" + args[2]);
                }
            }

            List<string> configRemoveFile = null;
            if (File.Exists(ListRemoveFileSqls))
            {
                configRemoveFile = File.ReadAllLines(ListRemoveFileSqls).ToList();
            }

            Console.WriteLine("Đang tổng hợp script trong: " + baseFolder);

            var versionFolders = Directory.GetDirectories(baseFolder)
                .Select(d => new
                {
                    Path = d,
                    Name = Path.GetFileName(d),
                    VersionKey = ParseVersion(Path.GetFileName(d))
                })
                .OrderBy(v => v.VersionKey, StringComparer.OrdinalIgnoreCase)
                .ToList();

            if (fromDate != null)
            {
                versionFolders = versionFolders
                    .Where(v => ExtractDate(v.Name) >= fromDate)
                    .ToList();
            }

            var sb = new StringBuilder();

            foreach (var vf in versionFolders)
            {
                sb.AppendLine(string.Format("-- ===================================="));
                sb.AppendLine(string.Format("-- VERSION: {0}", vf.Name));
                sb.AppendLine(string.Format("-- ====================================\n"));

                var sqlFiles = Directory.GetFiles(vf.Path, "*.sql", SearchOption.TopDirectoryOnly)
                    .OrderBy(f => ExtractNumericOrder(Path.GetFileNameWithoutExtension(f)))
                    .ThenBy(f => Path.GetFileName(f), StringComparer.OrdinalIgnoreCase)
                    .ToList();

                foreach (var file in sqlFiles)
                {
                    bool movenext = false;
                    if (configRemoveFile != null && configRemoveFile.Count > 0)
                    {
                        foreach (var item in configRemoveFile)
                        {
                            if (file.EndsWith(item))
                            {
                                movenext = true;
                                break;
                            }
                        }
                    }
                    if (movenext)
                    {
                        continue;
                    }

                    sb.AppendLine(string.Format("-- File: {0}", Path.GetFileName(file)));

                    string data = File.ReadAllText(file, Encoding.UTF8);
                    data = data.Replace(removeSql, "");
                    data = data.Replace(removeSql2, "");
                    data = data.Replace(removeSql3, "");
                    data = data.Replace(removeSql4, "");
                    sb.AppendLine(data);
                    sb.AppendLine("/"); // Oracle script separator
                    sb.AppendLine();
                }
            }

            File.WriteAllText(outputFile, sb.ToString(), Encoding.UTF8);

            Console.WriteLine("Đã tổng hợp xong -> " + outputFile);
        }

        // Hàm parse version dạng 1.2.0 -> Version(1,2,0)
        static string ParseVersion(string folderName)
        {
            // Cắt trước dấu "_" nếu có
            var parts = folderName.Split('_');
            var versionPart = parts.Length > 0 ? parts[0] : folderName;

            // Loại bỏ các ký tự thừa, chỉ giữ lại số và dấu chấm
            versionPart = new string(versionPart
                .Where(c => char.IsDigit(c) || c == '.')
                .ToArray());

            // Đảm bảo sắp xếp chuẩn dạng version
            Version v;
            if (Version.TryParse(versionPart, out v))
                return v.ToString(); // sẽ tự format 0211.1.0 -> 211.1.0 (ổn định khi so sánh)

            return versionPart;
        }

        static int ExtractNumericOrder(string fileName)
        {
            // Lấy phần số đầu tiên trong tên file (VD: "10_add_table" -> 10)
            var numPart = new string(fileName.TakeWhile(char.IsDigit).ToArray());

            int number;
            if (int.TryParse(numPart, out number))
                return number;

            return int.MaxValue; // nếu không có số thì đẩy xuống cuối
        }

        static DateTime? ExtractDate(string folderName)
        {
            var parts = folderName.Split('_');
            if (parts.Length < 2) return null;
            DateTime dt;
            if (DateTime.TryParseExact(parts[1], "yyyyMMdd", null, System.Globalization.DateTimeStyles.None, out dt))
                return dt;
            return null;
        }
    }
}
