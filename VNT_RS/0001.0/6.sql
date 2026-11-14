
Insert into VNT_RS.VNT_APPLICATION (APPLICATION_CODE,APPLICATION_NAME) values ('VNT','VNyTe');

Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Đặt lịch khám','/vnt_hospital_register/RegisterExamScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Lịch sử khám','/vnt_medical_history/MedicalHistoryScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Văn bản Bệnh viện','/vnt_document_hospital/DocumentHospitalScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Khám trực tuyến','/vnt_register_consultation/RegisterConsultationScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Gia đình','/vnt_people_relatives/PeopleRelativesScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Thông tin sinh tồn','/vnt_survival_info/SurvivalInfoScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Tra cứu thông tin thuốc','/vnt_medicine_info_lookup/MedicineInfoLookupScreen');

Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Hỏi bệnh','/vnt_ask_disease/AskDiseaseScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Chứng thư chữ ký số','/vnt_digital_signature_certificate/DigitalSignatureCertificateScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Đánh giá chất lượng','/vnt_quality_assessment/QualityAssessmentScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Cộng đồng','/vnt_community/CommunityScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Trao đổi','/vnt_exchange/ExchangeScreen');

Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Cơ sở y tế','/vnt_hospital_select/HospitalSelectScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Hồ sơ','/vnt_profile/ProfileScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Thông báo','/vnt_notification/NotificationScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Cài đặt','/vnt_config/ConfigScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Cập nhật thông tin','/vnt_update_myinfo/UpdateMyInfoScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Đổi mật khẩu','/vnt_change_password/ChangePasswordScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Xác thực hồ sơ','/vnt_profile_authentication/ProfileAuthenticationScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Thêm người thân','/vnt_people_relatives/PeopleRelativesCreateScreen');
Insert into VNT_RS.VNT_SCREEN (SCREEN_NAME,SCREEN_LINK) values ('Thông tin khám','/vnt_hospital_service_treatment_detail/HospitalServiceTreatmentDetailScreen');

COMMIT;
