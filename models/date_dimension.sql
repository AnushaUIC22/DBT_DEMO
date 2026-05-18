


WITH CTE AS(

select 
TO_TIMEStamp(STARTED_AT) As STARTED_AT,
Date(TO_TIMEStamp(STARTED_AT)) As Date_Started_at,
HOUR(TO_TIMEStamp(STARTED_AT)) As Hour_Started_At,
{{get_day('Started_at')}} AS Day_type,
{{get_season('Started_at')}} As Station_of_year

from 

{{ source('demo', 'bike') }}
WHERE STARTED_AT!= 'Started_at'
limit 10
)
select * from CTE