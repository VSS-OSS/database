-- Phieu chi dinh (ID = 21, code = '21')
UPDATE EMR_DOCUMENT_TYPE 
SET DOC_ROLE_TAG = 'order', SORT_MODE = 'PAIR' 
WHERE ID = 21;

-- Phieu ket qua (ID = 22, code = '22')
UPDATE EMR_DOCUMENT_TYPE 
SET DOC_ROLE_TAG = 'result', SORT_MODE = 'PAIR' 
WHERE ID = 22;
commit;