WITH Full_Data AS(
SELECT 1 AS month, * FROM pd2023_wk04_january
UNION ALL
SELECT 2, * FROM pd2023_wk04_february
UNION ALL
SELECT 3, * FROM pd2023_wk04_march
UNION ALL
SELECT 4, * FROM pd2023_wk04_april
UNION ALL
SELECT 5, * FROM pd2023_wk04_may
UNION ALL
SELECT 6, * FROM pd2023_wk04_june
UNION ALL
SELECT 7, * FROM pd2023_wk04_july
UNION ALL
SELECT 8, * FROM pd2023_wk04_august
UNION ALL
SELECT 9, * FROM pd2023_wk04_september
UNION ALL
SELECT 10, * FROM pd2023_wk04_october
UNION ALL
SELECT 11, * FROM pd2023_wk04_november
UNION ALL
SELECT 12, * FROM pd2023_wk04_december),

Joining_date AS (
SELECT * 
    , DATE_FROM_PARTS('2023', month, joining_day) AS JOINING_DATE
FROM FULL_DATA),

pivoted_data AS (
SELECT * 
FROM Joining_date
PIVOT (
    MAX(VALUE) FOR DEMOGRAPHIC IN ('Ethnicity', 'Account Type', 'Date of Birth'))
)

select
    ID
    , MIN(JOINING_DATE)
    , MIN("'Account Type'")
    , MIN(TO_DATE("'Date of Birth'", 'MM/DD/YYYY'))
    , MIN("'Ethnicity'")
from pivoted_data
GROUP BY ID;
