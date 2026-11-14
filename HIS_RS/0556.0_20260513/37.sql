UPDATE HIS_CONFIG
SET DESCRIPTION = 'Mô tả cho key MOS.HIS_SERVICE_REQ.PRESCRIPTION.IS_TRACKING_REQUIRED: ' || CHR(13) || CHR(10) ||
'' || CHR(13) || CHR(10) ||
'1 - Bắt buộc nhập tờ điều trị khi:' || CHR(13) || CHR(10) ||
'     + Kê đơn điều trị (mở từ buồng) - áp dụng mọi bệnh nhân' || CHR(13) || CHR(10) ||
'     + Kê đơn tủ trực - áp dụng cho bệnh nhân nội trú hoặc ngoại trú' || CHR(13) || CHR(10) ||
'2 - Bắt buộc nhập tờ điều trị khi:' || CHR(13) || CHR(10) ||
'     + Kê đơn phòng khám / tủ trực / điều trị - áp dụng cho bệnh nhân nội trú' || CHR(13) || CHR(10) ||
'     + Kê đơn phòng khám / điều trị - áp dụng cho bệnh nhân cấp cứu' || CHR(13) || CHR(10) ||
'     (Đơn CLS được đảm bảo có tờ điều trị qua bước chỉ định dịch vụ)' || CHR(13) || CHR(10) ||
'3 - Bắt buộc nhập tờ điều trị khi kê đơn thuốc ( đơn chỉ vật tư không bắt buộc) khi: ' || CHR(13) || CHR(10) ||
'     + Kê đơn điều trị - áp dụng cho mọi bệnh nhân' || CHR(13) || CHR(10) ||
'     + Kê đơn tủ trực - áp dụng cho bệnh nhân nội trú hoặc ngoại trú' || CHR(13) || CHR(10) ||
'4 - Bắt buộc nhập tờ điều trị khi kê đơn thuốc ( đơn chỉ vật tư không bắt buộc) khi kê đơn phòng khám/ tủ trực/ điều trị/ CLS/ YHCT - áp dụng cho bệnh nhân nội trú hoặc bệnh nhân cấp cứu' || CHR(13) || CHR(10) ||
'' || CHR(13) || CHR(10) ||
'Khác 1, 2, 3, 4: Không bắt buộc'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.PRESCRIPTION.IS_TRACKING_REQUIRED';
COMMIT;
