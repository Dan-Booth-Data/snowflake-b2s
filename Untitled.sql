WITH transactions AS(
select SUM(VALUE),
    'Q' || TO_VARCHAR(QUARTER(TO_DATE(TRANSACTION_DATE, 'DD/MM/YYYY HH24:MI:SS'))) AS Q,
    CASE WHEN ONLINE_OR_IN_PERSON = 1 THEN 'In-Person' ELSE 'Online' end AS ONLINE_OR_IN_PERSON1
from wk1input
where contains(transaction_code, 'DSB')
GROUP BY Q,ONLINE_OR_IN_PERSON1),

targets_cte AS(
SELECT *
FROM targets
UNPIVOT (
    Value FOR Quarter IN (Q1, Q2, Q3, Q4)
) AS Value)

select 
"SUM(VALUE)" AS Total
, ONLINE_OR_IN_PERSON
, Q
,Value AS Target
,Total - Target AS Variance
from transactions tran
inner join targets_cte targ
ON tran.Q = targ.QUARTER
AND tran.online_or_in_person1 = targ.ONLINE_OR_IN_PERSON;