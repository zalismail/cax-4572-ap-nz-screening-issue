USE DATABASE app_comp_pii;

WITH active_merchants_ind AS (
    SELECT DISTINCT 
        a.id AS merchant_id,
        CASE 
            WHEN LEGAL_ENTITY_C IS NULL THEN ENTITY_C
            ELSE LEGAL_ENTITY_C 
        END AS entity_c,
        a.gdp_region,
        a.COUNTRY_CODE
    FROM ap_raw_green.green.d_merchant AS a
    LEFT JOIN AP_RAW_GREEN.GREEN.RAW_M_D_SALESFORCESQ_OPPORTUNITY AS op
        ON TO_CHAR(a.id) = op.merchant_id_c
    LEFT JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_ACCOUNT AS b1
        ON TO_CHAR(a.id) = b1.merchant_id_c
    WHERE a.id IN (
        1048099, 1056830, 1039568, 1064785, 1058835, 1064815, 1057571, 1028776, 1069463, 1056163,
        1065496, 1067512, 1056825, 1056634, 1028579, 1018783, 1028113, 1037544, 1056966, 1056981,
        1049453, 1056971, 1048885, 1029310, 1067529, 1037559, 1050772, 1037571, 1035132, 1029312,
        1058830, 1040203, 1039284, 1049282, 1057397, 1057398, 1054678, 1052647, 1057572, 1022553,
        1059364, 1032446, 1028599, 1028214, 1031756, 1064793, 1039363, 1051863, 1048922, 1067520,
        1064094, 1039446, 1050685, 1040745, 1067511, 1028585, 1029282, 1028096, 1039435, 1032543,
        1058836, 1068395, 1051783, 1051798, 1059575, 1067524, 1036886, 1049284, 1056171, 1056638,
        1031376, 1039281, 1052413, 1068094, 1068097, 1028574, 1051794, 1068106, 1020623, 1021356,
        1032358, 1022372, 1043715, 1051861, 1068108, 1021182, 1022373, 1028778, 1037504, 1037542,
        1037558, 1037570, 1031292, 1059579, 1040740, 1014682, 1052092, 1035521, 1037508, 1044114,
        1051959, 1039454, 1052090, 1042721, 1032522, 1054909, 1049465, 1059363, 1059365, 1031293,
        1059981, 1038783, 1068102, 1068828, 1068833, 1038780, 1021360, 1038782, 1038788, 1069487,
        1054911, 1072201, 1052408, 1052411, 1052645, 1055439, 1019020, 1055446, 1039365, 1035494,
        1064782, 1059562, 1059565, 1047073, 1039449, 1069371, 1033175, 1069490, 1069497, 1017704,
        1053244, 1053471, 1053223, 1059984, 1041527, 1027585, 1041519, 1022983, 1028108, 1022563,
        1022984, 1040735, 1040750, 1033173, 1040027, 1031276, 1031283, 1040038, 1044959, 1017701,
        1017711, 1034954, 1040032, 1022370, 1022374, 1060151, 1022568, 1028119, 1022429, 1023140,
        1040162, 1061278, 1018782, 1040207, 1040208, 1022974, 1019431, 1018429, 1040278, 1040754,
        1019428, 1020834, 1019022, 1032342, 1019373, 1019379, 1040727, 1028605, 1063493, 1028594,
        1040738, 1041518, 1041480, 1041314, 1033195, 1045650, 1034960, 1031672, 1031685, 1035138,
        1060903, 1045659, 1033762, 1071578, 1045389, 1038791, 1047573, 1041428, 1043175, 1044104,
        1041528, 1039430, 1035961, 1035046, 1035974, 1043240, 1023116, 1036105, 1045653, 1034934,
        1043608, 1043241, 1035142, 1037538, 1044764, 1033155, 1033174, 1033177, 1037533, 1037564,
        1044958, 1040718, 1044768, 1037546, 1047571, 1043702, 1072092, 1033654, 1042712, 1033747,
        1034949, 1037229, 1071087, 1047113, 1047116, 1047112, 1071064, 1071066, 1056882, 1047107,
        1033279, 1043632, 1044966, 1056758, 1055448, 1047119, 1047142, 1048377, 1060786, 1071583,
        1045641, 1061434, 1060925, 1058838, 1022986, 1047106, 1063500, 1060195, 1063509, 1064791,
        1055620, 1055619, 1061276, 1022368, 1052410, 1072079, 1062861, 1064888, 1071585, 1071588,
        1071589, 1071597, 1071604, 1071607, 1055618, 1072161, 1056751, 1028606, 1044141, 1063088,
        1063496, 1072321, 1031282, 1071615, 1072740, 1062843, 1062855, 1062850, 1062852, 1059983,
        1064796, 1058745, 1059372, 1067508, 1063501, 1073280, 1073284, 1047144, 1018438, 1064812
    )
),

bo1 AS (
    SELECT DISTINCT 
        CASE 
            WHEN i1.MLS_PROSPECT_REF_C IS NULL THEN i1.key_id || '03'
            ELSE i1.MLS_PROSPECT_REF_C 
        END AS me_id,
        TRANSLATE(REGEXP_REPLACE(i.first_name_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS first_name,
        NULL AS middle_name,
        TRANSLATE(REGEXP_REPLACE(i.last_name_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS last_name,
        CASE 
            WHEN a1.country_code IN ('US','CA') THEN TO_CHAR(i.dob_c,'MM/DD/YYYY')
            ELSE TO_CHAR(i.dob_c,'DD/MM/YYYY') 
        END AS dob,
        TRANSLATE(REGEXP_REPLACE(i.street_address_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS address1,
        TRANSLATE(REGEXP_REPLACE(i1.city_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS suburb,
        CASE 
            WHEN i1.state_region_province_c = 'NA' THEN NULL
            WHEN i1.state_region_province_c = '-' THEN NULL
            ELSE TRANSLATE(REGEXP_REPLACE(i1.state_region_province_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') 
        END AS state,
        TRANSLATE(REGEXP_REPLACE(i1.postcode_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS postcode,
        CASE 
            WHEN rc.country IS NULL THEN TRANSLATE(REGEXP_REPLACE(ac.registered_country_c, '[.,/#!$%^&*;:{}=_`~()]'), CHR(10) || CHR(13) || CHR(9), '')
            ELSE rc.country 
        END AS country,
        a1.merchant_id,
        CURRENT_DATE AS date_last_screened
    FROM active_merchants_ind AS a1
    LEFT JOIN AP_RAW_GREEN.GREEN.RAW_M_D_SALESFORCESQ_OPPORTUNITY AS op
        ON TO_CHAR(a1.merchant_id) = op.merchant_id_c
    LEFT JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_ACCOUNT AS ac
        ON TO_CHAR(a1.merchant_id) = ac.merchant_id_c
    LEFT JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_LEGAL_ENTITY AS e
        ON a1.ENTITY_C = e.key_id
    INNER JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_INDIVIDUAL_C AS i1
        ON e.individual_1_c = i1.key_id
    LEFT JOIN ap_raw_red_merch.red.RAW_M_D_SALESFORCESQ_INDIVIDUAL_C__ZISMAIL_DSL3_SV AS i
        ON i.key_id = i1.key_id
    LEFT JOIN ap_raw_green.green.r_country_code AS rc
        ON a1.gdp_region = rc.gdp_region AND rc.country_code = a1.country_code
    WHERE i.first_name_c <> '__EMPTY__'
),

bo2 AS (
    SELECT DISTINCT 
        CASE 
            WHEN i1.MLS_PROSPECT_REF_C IS NULL THEN i1.key_id || '04'
            ELSE i1.MLS_PROSPECT_REF_C 
        END AS me_id,
        TRANSLATE(REGEXP_REPLACE(i.first_name_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS first_name,
        NULL AS middle_name,
        TRANSLATE(REGEXP_REPLACE(i.last_name_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS last_name,
        CASE 
            WHEN a1.country_code IN ('US','CA') THEN TO_CHAR(i.dob_c,'MM/DD/YYYY')
            ELSE TO_CHAR(i.dob_c,'DD/MM/YYYY') 
        END AS dob,
        TRANSLATE(REGEXP_REPLACE(i.street_address_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS address1,
        TRANSLATE(REGEXP_REPLACE(i1.city_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS suburb,
        CASE 
            WHEN i1.state_region_province_c = 'NA' THEN NULL
            WHEN i1.state_region_province_c = '-' THEN NULL
            ELSE TRANSLATE(REGEXP_REPLACE(i1.state_region_province_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') 
        END AS state,
        TRANSLATE(REGEXP_REPLACE(i1.postcode_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS postcode,
        CASE 
            WHEN rc.country IS NULL THEN TRANSLATE(REGEXP_REPLACE(ac.registered_country_c, '[.,/#!$%^&*;:{}=_`~()]'), CHR(10) || CHR(13) || CHR(9), '')
            ELSE rc.country 
        END AS country,
        a1.merchant_id,
        CURRENT_DATE AS date_last_screened
    FROM active_merchants_ind AS a1
    LEFT JOIN AP_RAW_GREEN.GREEN.RAW_M_D_SALESFORCESQ_OPPORTUNITY AS op
        ON TO_CHAR(a1.merchant_id) = op.merchant_id_c
    LEFT JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_ACCOUNT AS ac
        ON TO_CHAR(a1.merchant_id) = ac.merchant_id_c
    LEFT JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_LEGAL_ENTITY AS e
        ON a1.ENTITY_C = e.key_id
    INNER JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_INDIVIDUAL_C AS i1
        ON e.individual_2_c = i1.key_id
    LEFT JOIN ap_raw_red_merch.red.RAW_M_D_SALESFORCESQ_INDIVIDUAL_C__ZISMAIL_DSL3_SV AS i
        ON i.key_id = i1.key_id
    LEFT JOIN ap_raw_green.green.r_country_code AS rc
        ON a1.gdp_region = rc.gdp_region AND rc.country_code = a1.country_code
    WHERE i.first_name_c <> '__EMPTY__'
),

bo3 AS (
    SELECT DISTINCT 
        CASE 
            WHEN i1.MLS_PROSPECT_REF_C IS NULL THEN i1.key_id || '05'
            ELSE i1.MLS_PROSPECT_REF_C 
        END AS me_id,
        TRANSLATE(REGEXP_REPLACE(i.first_name_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS first_name,
        NULL AS middle_name,
        TRANSLATE(REGEXP_REPLACE(i.last_name_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS last_name,
        CASE 
            WHEN a1.country_code IN ('US','CA') THEN TO_CHAR(i.dob_c,'MM/DD/YYYY')
            ELSE TO_CHAR(i.dob_c,'DD/MM/YYYY') 
        END AS dob,
        TRANSLATE(REGEXP_REPLACE(i.street_address_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS address1,
        TRANSLATE(REGEXP_REPLACE(i1.city_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS suburb,
        CASE 
            WHEN i1.state_region_province_c = 'NA' THEN NULL
            WHEN i1.state_region_province_c = '-' THEN NULL
            ELSE TRANSLATE(REGEXP_REPLACE(i1.state_region_province_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') 
        END AS state,
        TRANSLATE(REGEXP_REPLACE(i1.postcode_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS postcode,
        CASE 
            WHEN rc.country IS NULL THEN TRANSLATE(REGEXP_REPLACE(ac.registered_country_c, '[.,/#!$%^&*;:{}=_`~()]'), CHR(10) || CHR(13) || CHR(9), '')
            ELSE rc.country 
        END AS country,
        a1.merchant_id,
        CURRENT_DATE AS date_last_screened
    FROM active_merchants_ind AS a1
    LEFT JOIN AP_RAW_GREEN.GREEN.RAW_M_D_SALESFORCESQ_OPPORTUNITY AS op
        ON TO_CHAR(a1.merchant_id) = op.merchant_id_c
    LEFT JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_ACCOUNT AS ac
        ON TO_CHAR(a1.merchant_id) = ac.merchant_id_c
    LEFT JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_LEGAL_ENTITY AS e
        ON a1.ENTITY_C = e.key_id
    INNER JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_INDIVIDUAL_C AS i1
        ON e.individual_3_c = i1.key_id
    LEFT JOIN ap_raw_red_merch.red.RAW_M_D_SALESFORCESQ_INDIVIDUAL_C__ZISMAIL_DSL3_SV AS i
        ON i.key_id = i1.key_id
    LEFT JOIN ap_raw_green.green.r_country_code AS rc
        ON a1.gdp_region = rc.gdp_region AND rc.country_code = a1.country_code
    WHERE i.first_name_c <> '__EMPTY__'
),

bo4 AS (
    SELECT DISTINCT 
        CASE 
            WHEN i1.MLS_PROSPECT_REF_C IS NULL THEN i1.key_id || '06'
            ELSE i1.MLS_PROSPECT_REF_C 
        END AS me_id,
        TRANSLATE(REGEXP_REPLACE(i.first_name_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS first_name,
        NULL AS middle_name,
        TRANSLATE(REGEXP_REPLACE(i.last_name_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS last_name,
        CASE 
            WHEN a1.country_code IN ('US','CA') THEN TO_CHAR(i.dob_c,'MM/DD/YYYY')
            ELSE TO_CHAR(i.dob_c,'DD/MM/YYYY') 
        END AS dob,
        TRANSLATE(REGEXP_REPLACE(i.street_address_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS address1,
        TRANSLATE(REGEXP_REPLACE(i1.city_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS suburb,
        CASE 
            WHEN i1.state_region_province_c = 'NA' THEN NULL
            WHEN i1.state_region_province_c = '-' THEN NULL
            ELSE TRANSLATE(REGEXP_REPLACE(i1.state_region_province_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') 
        END AS state,
        TRANSLATE(REGEXP_REPLACE(i1.postcode_c, '[.,/#!$%^&*;:{}=_`"~()]'), CHR(10) || CHR(13) || CHR(9), '') AS postcode,
        CASE 
            WHEN rc.country IS NULL THEN TRANSLATE(REGEXP_REPLACE(ac.registered_country_c, '[.,/#!$%^&*;:{}=_`~()]'), CHR(10) || CHR(13) || CHR(9), '')
            ELSE rc.country 
        END AS country,
        a1.merchant_id,
        CURRENT_DATE AS date_last_screened
    FROM active_merchants_ind AS a1
    LEFT JOIN AP_RAW_GREEN.GREEN.RAW_M_D_SALESFORCESQ_OPPORTUNITY AS op
        ON TO_CHAR(a1.merchant_id) = op.merchant_id_c
    LEFT JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_ACCOUNT AS ac
        ON TO_CHAR(a1.merchant_id) = ac.merchant_id_c
    LEFT JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_LEGAL_ENTITY AS e
        ON a1.ENTITY_C = e.key_id
    INNER JOIN ap_raw_green.green.RAW_M_D_SALESFORCESQ_INDIVIDUAL_C AS i1
        ON e.individual_4_c = i1.key_id
    LEFT JOIN ap_raw_red_merch.red.RAW_M_D_SALESFORCESQ_INDIVIDUAL_C__ZISMAIL_DSL3_SV AS i
        ON i.key_id = i1.key_id
    LEFT JOIN ap_raw_green.green.r_country_code AS rc
        ON a1.gdp_region = rc.gdp_region AND rc.country_code = a1.country_code
    WHERE i.first_name_c <> '__EMPTY__'
)

-- Final result combining all business owner datasets
SELECT DISTINCT * FROM bo1
UNION
SELECT DISTINCT * FROM bo2
UNION
SELECT DISTINCT * FROM bo3
UNION
SELECT DISTINCT * FROM bo4;
