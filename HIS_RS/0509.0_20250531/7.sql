CREATE OR REPLACE FUNCTION BM_CALCULATE_DIVISION(P_INPUT VARCHAR2) RETURN NUMBER IS
  V_INPUT       VARCHAR2(100); -- Khai báo biến v_input 
  V_NUMERATOR   NUMBER;
  V_DENOMINATOR NUMBER;
  V_RESULT      NUMBER;
BEGIN
  -- Thay dấu phẩy thành dấu chấm để xử lý số thập phân 
  V_INPUT := REPLACE(P_INPUT, ',', '.');
  -- Kiểm tra xem chuỗi có chứa dấu '/' không 
  IF INSTR(V_INPUT, '/') = 0 THEN
    -- Nếu không có '/', chuyển chuỗi thành số và trả về 
    V_RESULT := TO_NUMBER(V_INPUT);
    RETURN V_RESULT;
  ELSE
    -- Tách tử số và mẫu số dựa trên dấu '/' 
    V_NUMERATOR   := TO_NUMBER(REGEXP_SUBSTR(V_INPUT, '[^/]+', 1, 1));
    V_DENOMINATOR := TO_NUMBER(REGEXP_SUBSTR(V_INPUT, '[^/]+', 1, 2));
    -- Kiểm tra mẫu số khác 0 và tính kết quả 
    IF V_DENOMINATOR != 0 THEN
      V_RESULT := V_NUMERATOR / V_DENOMINATOR;
      RETURN V_RESULT;
    ELSE
      RETURN NULL;
    END IF;
  END IF;
EXCEPTION
  -- Nếu có lỗi (ví dụ: định dạng sai, không phải số), trả về NULL 
  WHEN OTHERS THEN
    RETURN NULL;
END BM_CALCULATE_DIVISION;