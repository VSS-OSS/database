-- =============================================
-- MIMS INTEGRATION DATABASE SCHEMA
-- Version: 1.2
-- Date: 2025-12-29
-- Description: Database schema for MIMS API integration
-- Updated: Support for 4 core modules (Drug-Drug, Drug-Allergy, Duplicate, VN Contraindication)
-- =============================================

-- =============================================
-- 1. CREATE SEQUENCE FOR PRIMARY KEYS
-- =============================================

CREATE SEQUENCE HIS_MIMS_MAPPING_SEQ START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE HIS_MIMS_ALLERGY_MAPPING_SEQ START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE HIS_MIMS_INTERACTION_LOG_SEQ START WITH 1 INCREMENT BY 1;

-- =============================================
-- 2. TABLE: HIS_MIMS_MAPPING
-- Purpose: Mapping between HIS drugs/ingredients and MIMS GUID
-- =============================================

CREATE TABLE HIS_MIMS_MAPPING
(
    ID                      NUMBER(19) NOT NULL,
    CREATE_TIME             NUMBER(14),
    MODIFY_TIME             NUMBER(14),
    CREATOR                 VARCHAR2(100),
    MODIFIER                VARCHAR2(100),
    APP_CREATOR             VARCHAR2(100),
    APP_MODIFIER            VARCHAR2(100),
    IS_ACTIVE               NUMBER(1) DEFAULT 1,
    IS_DELETE               NUMBER(1) DEFAULT 0,
    GROUP_CODE              VARCHAR2(25),
    
    -- Mapping Type:
    -- 1=CDS MEDICINE_TYPE (uses MIMS_GUID)
    -- 2=CDS ACTIVE_INGREDIENT (uses MIMS_GUID)
    -- 3=VN MEDICINE_TYPE (uses VN_ITEM_CODE)
    -- 4=VN ACTIVE_INGREDIENT (uses VN_ITEM_CODE)
    MAPPING_TYPE            NUMBER(2) NOT NULL,
    
    -- HIS Reference (One of these must be NOT NULL)
    MEDICINE_TYPE_ID        NUMBER(19),
    ACTIVE_INGREDIENT_ID    NUMBER(19),
    
    -- MIMS Reference (for CDS modules: Drug-Drug, Drug-Allergy, etc.)
    MIMS_GUID               VARCHAR2(100),
    MIMS_NAME               NVARCHAR2(500),
    MIMS_CODE               VARCHAR2(100),
    MIMS_TYPE               NUMBER(2),         -- 1=GGPI, 2=Product, 3=GenericItem, 4=Molecule, 5=SubstanceClass
    
    -- VN Reference (for VN Contraindication module)
    VN_ITEM_CODE            VARCHAR2(100),     -- VN Item Code (e.g., "21863" for Aspirin)
    VN_ITEM_NAME            NVARCHAR2(500),    -- Vietnamese name
    
    -- Metadata
    MAPPING_STATUS          NUMBER(2) DEFAULT 1,
    LAST_VERIFIED_TIME      NUMBER(14),
    VERIFIED_BY             VARCHAR2(100),
    VERIFICATION_NOTE       NVARCHAR2(1000),
    NOTE                    NVARCHAR2(2000),
    
    -- Audit
    MAPPING_SOURCE          VARCHAR2(50),  -- MANUAL, IMPORT, AUTO
    CONFIDENCE_SCORE        NUMBER(3,2),   -- 0.00-1.00 for auto-mapping
    
    CONSTRAINT PK_HIS_MIMS_MAPPING PRIMARY KEY (ID)
);

-- =============================================
-- 3. TABLE: HIS_MIMS_ALLERGY_MAPPING
-- Purpose: Mapping between HIS allergy and MIMS allergy codes
-- Note: Different structure from drug mapping as per MIMS requirement
-- =============================================

CREATE TABLE HIS_MIMS_ALLERGY_MAPPING
(
    ID                      NUMBER(19) NOT NULL,
    CREATE_TIME             NUMBER(14),
    MODIFY_TIME             NUMBER(14),
    CREATOR                 VARCHAR2(100),
    MODIFIER                VARCHAR2(100),
    APP_CREATOR             VARCHAR2(100),
    APP_MODIFIER            VARCHAR2(100),
    IS_ACTIVE               NUMBER(1) DEFAULT 1,
    IS_DELETE               NUMBER(1) DEFAULT 0,
    GROUP_CODE              VARCHAR2(25),
    
    -- HIS Allergy Reference
    ALLERGENIC_ID           NUMBER(19),
    ACTIVE_INGREDIENT_ID    NUMBER(19),
    
    -- MIMS Allergy Reference (Different from drug GUID)
    MIMS_ALLERGY_CODE       VARCHAR2(100) NOT NULL,
    MIMS_ALLERGY_NAME       NVARCHAR2(500),
    MIMS_ALLERGY_TYPE       VARCHAR2(50),  -- DRUG, FOOD, ENVIRONMENTAL, etc.
    MIMS_ALLERGY_CATEGORY   VARCHAR2(50),
    
    -- Clinical Information
    SEVERITY_LEVEL          NUMBER(2),     -- 1=Mild, 2=Moderate, 3=Severe, 4=Life-threatening
    REACTION_TYPE           NVARCHAR2(500), -- Type of allergic reaction
    
    -- Metadata
    MAPPING_STATUS          NUMBER(2) DEFAULT 1,
    LAST_VERIFIED_TIME      NUMBER(14),
    VERIFIED_BY             VARCHAR2(100),
    VERIFICATION_NOTE       NVARCHAR2(1000),
    NOTE                    NVARCHAR2(2000),
    
    -- Audit
    MAPPING_SOURCE          VARCHAR2(50),
    CONFIDENCE_SCORE        NUMBER(3,2),
    
    CONSTRAINT PK_HIS_MIMS_ALLERGY_MAPPING PRIMARY KEY (ID)
);

-- =============================================
-- 4. TABLE: HIS_MIMS_INTERACTION_LOG
-- Purpose: Log all MIMS API interaction checks for audit and troubleshooting
-- =============================================

CREATE TABLE HIS_MIMS_INTERACTION_LOG
(
    ID                      NUMBER(19) NOT NULL,
    CREATE_TIME             NUMBER(14),
    MODIFY_TIME             NUMBER(14),
    CREATOR                 VARCHAR2(100),
    MODIFIER                VARCHAR2(100),
    APP_CREATOR             VARCHAR2(100),
    APP_MODIFIER            VARCHAR2(100),
    IS_ACTIVE               NUMBER(1) DEFAULT 1,
    IS_DELETE               NUMBER(1) DEFAULT 0,
    GROUP_CODE              VARCHAR2(25),
    
    -- Context
    TREATMENT_ID            NUMBER(19),
    SERVICE_REQ_ID          NUMBER(19),
    EXP_MEST_ID             NUMBER(19),     -- Phiếu xuất thuốc
    PATIENT_ID              NUMBER(19),
    
    -- Request Information
    MODULE_TYPE             NUMBER(3) NOT NULL, -- 1=Drug-Drug, 2=Drug-Allergy, 4=Duplicate Ingredient, 5=Duplicate Therapy, 100=VN Contraindication
    REQUEST_TYPE            VARCHAR2(50) NOT NULL, -- INTERACTION, ALLERGY, DUPLICATE, VN_CONTRAINDICATION
    REQUEST_ENDPOINT        VARCHAR2(500),
    REQUEST_XML             CLOB,
    REQUEST_PARAMS          CLOB,           -- JSON of additional parameters
    
    -- Drugs Involved
    CHECKED_GUIDS           CLOB,           -- JSON array of MIMS GUIDs (for CDS modules)
    CHECKED_VN_ITEM_CODES   CLOB,           -- JSON array of VN Item Codes (for VN module)
    CHECKED_ALLERGY_CODES   CLOB,           -- JSON array of allergy codes (for Drug-Allergy module)
    DRUG_COUNT              NUMBER(5),
    UNMAPPED_DRUG_COUNT     NUMBER(5),      -- Number of drugs without MIMS mapping
    
    -- Patient Profile Sent
    PATIENT_AGE             NUMBER(5),
    PATIENT_GENDER          VARCHAR2(1),
    PATIENT_WEIGHT_KG       NUMBER(6,2),
    PATIENT_HEIGHT_CM       NUMBER(6,2),
    IS_PREGNANT             NUMBER(1),
    IS_LACTATING            NUMBER(1),
    
    -- Response Information
    RESPONSE_STATUS_CODE    NUMBER(5),
    RESPONSE_XML            CLOB,
    RESPONSE_HTML           CLOB,
    RESPONSE_TYPE           VARCHAR2(20),   -- xml, html
    
    -- Alert Results
    HAS_ALERT               NUMBER(1) DEFAULT 0,
    ALERT_COUNT             NUMBER(10) DEFAULT 0,
    HAS_SEVERE_ALERT        NUMBER(1) DEFAULT 0,
    HIGHEST_SEVERITY        VARCHAR2(50),   -- Severe, Moderate, Minor, Caution
    
    -- Alert Type Breakdown
    DRUG_DRUG_COUNT         NUMBER(5) DEFAULT 0,
    DRUG_ALLERGY_COUNT      NUMBER(5) DEFAULT 0,
    DRUG_HEALTH_COUNT       NUMBER(5) DEFAULT 0,
    DUPLICATE_ING_COUNT     NUMBER(5) DEFAULT 0,
    DUPLICATE_THER_COUNT    NUMBER(5) DEFAULT 0,
    PREGNANCY_COUNT         NUMBER(5) DEFAULT 0,
    LACTATION_COUNT         NUMBER(5) DEFAULT 0,
    DOSE_CHECK_COUNT        NUMBER(5) DEFAULT 0,
    
    -- Performance Metrics
    RESPONSE_TIME_MS        NUMBER(10),
    REQUEST_SIZE_BYTES      NUMBER(10),
    RESPONSE_SIZE_BYTES     NUMBER(10),
    
    -- Status
    IS_SUCCESS              NUMBER(1) DEFAULT 1,
    ERROR_CODE              VARCHAR2(50),
    ERROR_MESSAGE           NVARCHAR2(2000),
    
    -- User Action
    USER_ACKNOWLEDGED       NUMBER(1) DEFAULT 0,  -- User đã xem cảnh báo
    USER_OVERRIDE           NUMBER(1) DEFAULT 0,  -- User bỏ qua cảnh báo
    OVERRIDE_REASON         NVARCHAR2(1000),
    OVERRIDE_BY             VARCHAR2(100),
    OVERRIDE_TIME           NUMBER(14),
    
    -- Additional Info
    NOTE                    NVARCHAR2(2000),
    
    CONSTRAINT PK_HIS_MIMS_INTERACTION_LOG PRIMARY KEY (ID)
);

-- =============================================
-- 5. INDEXES
-- =============================================

-- HIS_MIMS_MAPPING Indexes
CREATE INDEX IDX_MIMS_MAP_METY ON HIS_MIMS_MAPPING(MEDICINE_TYPE_ID);
CREATE INDEX IDX_MIMS_MAP_ACIN ON HIS_MIMS_MAPPING(ACTIVE_INGREDIENT_ID);
CREATE INDEX IDX_MIMS_MAP_GUID ON HIS_MIMS_MAPPING(MIMS_GUID);
CREATE INDEX IDX_MIMS_MAP_VN_CODE ON HIS_MIMS_MAPPING(VN_ITEM_CODE);
CREATE INDEX IDX_MIMS_MAP_TYPE ON HIS_MIMS_MAPPING(MAPPING_TYPE);
CREATE INDEX IDX_MIMS_MAP_STATUS ON HIS_MIMS_MAPPING(MAPPING_STATUS);
CREATE INDEX IDX_MIMS_MAP_MIMS_TYPE ON HIS_MIMS_MAPPING(MIMS_TYPE);

-- Unique constraints (only active, non-deleted records)
-- Oracle uses function-based index instead of WHERE clause (which is PostgreSQL syntax)
CREATE UNIQUE INDEX UK_MIMS_MAP_METY ON HIS_MIMS_MAPPING(
    CASE WHEN IS_DELETE = 0 AND MEDICINE_TYPE_ID IS NOT NULL 
    THEN MEDICINE_TYPE_ID END
);
CREATE UNIQUE INDEX UK_MIMS_MAP_ACIN ON HIS_MIMS_MAPPING(
    CASE WHEN IS_DELETE = 0 AND ACTIVE_INGREDIENT_ID IS NOT NULL 
    THEN ACTIVE_INGREDIENT_ID END
);

-- HIS_MIMS_ALLERGY_MAPPING Indexes
CREATE INDEX IDX_MIMS_ALLERGY_ALGC ON HIS_MIMS_ALLERGY_MAPPING(ALLERGENIC_ID);
CREATE INDEX IDX_MIMS_ALLERGY_ACIN ON HIS_MIMS_ALLERGY_MAPPING(ACTIVE_INGREDIENT_ID);
CREATE INDEX IDX_MIMS_ALLERGY_CODE ON HIS_MIMS_ALLERGY_MAPPING(MIMS_ALLERGY_CODE);
CREATE INDEX IDX_MIMS_ALLERGY_TYPE ON HIS_MIMS_ALLERGY_MAPPING(MIMS_ALLERGY_TYPE);

-- HIS_MIMS_INTERACTION_LOG Indexes
CREATE INDEX IDX_MIMS_LOG_TREAT ON HIS_MIMS_INTERACTION_LOG(TREATMENT_ID);
CREATE INDEX IDX_MIMS_LOG_SERVREQ ON HIS_MIMS_INTERACTION_LOG(SERVICE_REQ_ID);
CREATE INDEX IDX_MIMS_LOG_EXPMEST ON HIS_MIMS_INTERACTION_LOG(EXP_MEST_ID);
CREATE INDEX IDX_MIMS_LOG_PATIENT ON HIS_MIMS_INTERACTION_LOG(PATIENT_ID);
CREATE INDEX IDX_MIMS_LOG_TIME ON HIS_MIMS_INTERACTION_LOG(CREATE_TIME);
CREATE INDEX IDX_MIMS_LOG_MODULE ON HIS_MIMS_INTERACTION_LOG(MODULE_TYPE);
CREATE INDEX IDX_MIMS_LOG_TYPE ON HIS_MIMS_INTERACTION_LOG(REQUEST_TYPE);
CREATE INDEX IDX_MIMS_LOG_ALERT ON HIS_MIMS_INTERACTION_LOG(HAS_ALERT);
CREATE INDEX IDX_MIMS_LOG_SEVERE ON HIS_MIMS_INTERACTION_LOG(HAS_SEVERE_ALERT);

-- =============================================
-- 6. FOREIGN KEY CONSTRAINTS
-- =============================================

-- HIS_MIMS_MAPPING Foreign Keys
ALTER TABLE HIS_MIMS_MAPPING 
    ADD CONSTRAINT FK_MIMS_MAP_METY 
    FOREIGN KEY (MEDICINE_TYPE_ID) 
    REFERENCES HIS_MEDICINE_TYPE(ID);

ALTER TABLE HIS_MIMS_MAPPING 
    ADD CONSTRAINT FK_MIMS_MAP_ACIN 
    FOREIGN KEY (ACTIVE_INGREDIENT_ID) 
    REFERENCES HIS_ACTIVE_INGREDIENT(ID);

-- HIS_MIMS_ALLERGY_MAPPING Foreign Keys
ALTER TABLE HIS_MIMS_ALLERGY_MAPPING 
    ADD CONSTRAINT FK_MIMS_ALLERGY_ALGC 
    FOREIGN KEY (ALLERGENIC_ID) 
    REFERENCES HIS_ALLERGENIC(ID);

ALTER TABLE HIS_MIMS_ALLERGY_MAPPING 
    ADD CONSTRAINT FK_MIMS_ALLERGY_ACIN 
    FOREIGN KEY (ACTIVE_INGREDIENT_ID) 
    REFERENCES HIS_ACTIVE_INGREDIENT(ID);

-- HIS_MIMS_INTERACTION_LOG Foreign Keys
ALTER TABLE HIS_MIMS_INTERACTION_LOG 
    ADD CONSTRAINT FK_MIMS_LOG_TREAT 
    FOREIGN KEY (TREATMENT_ID) 
    REFERENCES HIS_TREATMENT(ID);

ALTER TABLE HIS_MIMS_INTERACTION_LOG 
    ADD CONSTRAINT FK_MIMS_LOG_SERVREQ 
    FOREIGN KEY (SERVICE_REQ_ID) 
    REFERENCES HIS_SERVICE_REQ(ID);

ALTER TABLE HIS_MIMS_INTERACTION_LOG 
    ADD CONSTRAINT FK_MIMS_LOG_PATIENT 
    FOREIGN KEY (PATIENT_ID) 
    REFERENCES HIS_PATIENT(ID);

-- =============================================
-- 7. CHECK CONSTRAINTS
-- =============================================

-- HIS_MIMS_MAPPING: Must have either MEDICINE_TYPE_ID or ACTIVE_INGREDIENT_ID
ALTER TABLE HIS_MIMS_MAPPING 
    ADD CONSTRAINT CHK_MIMS_MAP_REF 
    CHECK ((MEDICINE_TYPE_ID IS NOT NULL AND ACTIVE_INGREDIENT_ID IS NULL) OR
           (MEDICINE_TYPE_ID IS NULL AND ACTIVE_INGREDIENT_ID IS NOT NULL));

-- HIS_MIMS_MAPPING: MAPPING_TYPE must match reference and have correct identifier
ALTER TABLE HIS_MIMS_MAPPING 
    ADD CONSTRAINT CHK_MIMS_MAP_TYPE 
    CHECK ((MAPPING_TYPE = 1 AND MEDICINE_TYPE_ID IS NOT NULL AND MIMS_GUID IS NOT NULL) OR
           (MAPPING_TYPE = 2 AND ACTIVE_INGREDIENT_ID IS NOT NULL AND MIMS_GUID IS NOT NULL) OR
           (MAPPING_TYPE = 3 AND MEDICINE_TYPE_ID IS NOT NULL AND VN_ITEM_CODE IS NOT NULL) OR
           (MAPPING_TYPE = 4 AND ACTIVE_INGREDIENT_ID IS NOT NULL AND VN_ITEM_CODE IS NOT NULL));

-- HIS_MIMS_ALLERGY_MAPPING: Must have either ALLERGENIC_ID or ACTIVE_INGREDIENT_ID
ALTER TABLE HIS_MIMS_ALLERGY_MAPPING 
    ADD CONSTRAINT CHK_MIMS_ALLERGY_REF 
    CHECK (ALLERGENIC_ID IS NOT NULL OR ACTIVE_INGREDIENT_ID IS NOT NULL);

-- =============================================
-- 8. ALTER EXISTING TABLES
-- =============================================

-- Add MIMS columns to HIS_ACTIVE_INGREDIENT
ALTER TABLE HIS_ACTIVE_INGREDIENT ADD (
    MIMS_GUID               VARCHAR2(100),
    MIMS_NAME               NVARCHAR2(500),
    MIMS_TYPE               NUMBER(2),
    MIMS_LAST_SYNC_TIME     NUMBER(14),
    IS_MIMS_MAPPED          NUMBER(1) DEFAULT 0,
    MIMS_MAPPING_STATUS     NUMBER(2) DEFAULT 0,  -- 0=Not mapped, 1=Mapped, 2=Verified
    MIMS_MAPPING_NOTE       NVARCHAR2(1000)
);

CREATE INDEX IDX_ACIN_MIMS_GUID ON HIS_ACTIVE_INGREDIENT(MIMS_GUID);
CREATE INDEX IDX_ACIN_MIMS_MAPPED ON HIS_ACTIVE_INGREDIENT(IS_MIMS_MAPPED);

COMMENT ON COLUMN HIS_ACTIVE_INGREDIENT.MIMS_GUID IS 'MIMS GUID for this active ingredient';
COMMENT ON COLUMN HIS_ACTIVE_INGREDIENT.MIMS_TYPE IS '1=GGPI, 2=Product, 3=GenericItem, 4=Molecule, 5=SubstanceClass';
COMMENT ON COLUMN HIS_ACTIVE_INGREDIENT.IS_MIMS_MAPPED IS '1 = Mapped to MIMS, 0 = Not mapped';

-- Add MIMS columns to HIS_MEDICINE_TYPE
ALTER TABLE HIS_MEDICINE_TYPE ADD (
    MIMS_GUID               VARCHAR2(100),
    MIMS_NAME               NVARCHAR2(500),
    MIMS_TYPE               NUMBER(2),
    MIMS_LAST_SYNC_TIME     NUMBER(14),
    IS_MIMS_MAPPED          NUMBER(1) DEFAULT 0,
    MIMS_MAPPING_STATUS     NUMBER(2) DEFAULT 0,
    MIMS_MAPPING_NOTE       NVARCHAR2(1000)
);

CREATE INDEX IDX_METY_MIMS_GUID ON HIS_MEDICINE_TYPE(MIMS_GUID);
CREATE INDEX IDX_METY_MIMS_MAPPED ON HIS_MEDICINE_TYPE(IS_MIMS_MAPPED);

COMMENT ON COLUMN HIS_MEDICINE_TYPE.MIMS_GUID IS 'MIMS GUID for this medicine type';
COMMENT ON COLUMN HIS_MEDICINE_TYPE.MIMS_TYPE IS '1=GGPI, 2=Product, 3=GenericItem, 4=Molecule, 5=SubstanceClass';
COMMENT ON COLUMN HIS_MEDICINE_TYPE.IS_MIMS_MAPPED IS '1 = Mapped to MIMS, 0 = Not mapped';

-- Add MIMS columns to HIS_ALLERGENIC
ALTER TABLE HIS_ALLERGENIC ADD (
    MIMS_ALLERGY_CODE       VARCHAR2(100),
    MIMS_ALLERGY_NAME       NVARCHAR2(500),
    IS_MIMS_MAPPED          NUMBER(1) DEFAULT 0,
    MIMS_MAPPING_NOTE       NVARCHAR2(1000)
);

CREATE INDEX IDX_ALGC_MIMS_CODE ON HIS_ALLERGENIC(MIMS_ALLERGY_CODE);
CREATE INDEX IDX_ALGC_MIMS_MAPPED ON HIS_ALLERGENIC(IS_MIMS_MAPPED);

-- =============================================
-- 10. COMMENTS
-- =============================================

COMMENT ON TABLE HIS_MIMS_MAPPING IS 'Mapping between HIS drugs/ingredients and MIMS GUID or VN Item Code';
COMMENT ON COLUMN HIS_MIMS_MAPPING.MIMS_GUID IS 'MIMS GUID for CDS modules (Drug-Drug, Drug-Allergy, Duplicate)';
COMMENT ON COLUMN HIS_MIMS_MAPPING.MIMS_TYPE IS '1=GGPI, 2=Product, 3=GenericItem, 4=Molecule, 5=SubstanceClass';
COMMENT ON COLUMN HIS_MIMS_MAPPING.VN_ITEM_CODE IS 'VN Item Code for VN Contraindication module';
COMMENT ON COLUMN HIS_MIMS_INTERACTION_LOG.MODULE_TYPE IS '1=Drug-Drug, 2=Drug-Allergy, 4=Duplicate Ingredient, 5=Duplicate Therapy, 100=VN Contraindication';
COMMENT ON TABLE HIS_MIMS_ALLERGY_MAPPING IS 'Mapping between HIS allergies and MIMS allergy codes';
COMMENT ON TABLE HIS_MIMS_INTERACTION_LOG IS 'Log of all MIMS API interaction checks';
COMMENT ON COLUMN HIS_MIMS_INTERACTION_LOG.CHECKED_VN_ITEM_CODES IS 'JSON array of VN Item Codes for VN Contraindication checks';

-- =============================================
-- END OF SCRIPT
-- =============================================
