--Sau khi chay script nay can kiem tra lai bang LIS_TEST_INDEX_MAP
--Kiem tra CONSTRAINTS: co 1 PK, 1 UK1 (test_index_code & machine_index_id)
--Kiem tra index: index1 (machine_index_id), uk1 (2 truong tuong ung voi uk1 constraint)
--Neu khong giong thi goi cho KhoaKN de dc ho tro

DROP INDEX LIS_TEST_INDEX_MAP_INDEX2;

CREATE INDEX LIS_TEST_INDEX_MAP_INDEX1 ON LIS_TEST_INDEX_MAP (MACHINE_INDEX_ID);