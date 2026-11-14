CREATE OR REPLACE FUNCTION FUN_CONVERT_TO_UNSIGN (P_INPUT_STR VARCHAR2) RETURN VARCHAR2 AS
    V_RESULT   VARCHAR2(4000) := NULL;
BEGIN
    IF
        P_INPUT_STR IS NOT NULL
    THEN
        V_RESULT := TRANSLATE(P_INPUT_STR,'áàảãạăắằẳẵặâấầẩẫậđéèẻẽẹêếềểễệíìỉĩịóòỏõọôốồổỗộơớờởỡợúùủũụưứừửữựýỳỷỹỵÁÀẢÃẠĂẮẰẲẴẶÂẤẦẨẪẬĐÉÈẺẼẸÊẾỀỂỄỆÍÌỈĨỊÓÒỎÕỌÔỐỒỔỖỘƠỚỜỞỠỢÚÙỦŨỤƯỨỪỬỮỰÝỲỶỸỴ','aaaaaaaaaaaaaaaaadeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyyAAAAAAAAAAAAAAAAADEEEEEEEEEEEIIIIIOOOOOOOOOOOOOOOOOUUUUUUUUUUUYYYYY');
    END IF;

    RETURN V_RESULT;
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END FUN_CONVERT_TO_UNSIGN;