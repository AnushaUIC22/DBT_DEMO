WITH CTE AS(

select 
TO_TIMEStamp(STARTED_AT) As STARTED_AT,
Date(TO_TIMEStamp(STARTED_AT)) As Date_Sarted_at,
HOUR(TO_TIMEStamp(STARTED_AT)) As Hour_Started_At,
CASE
WHEN
Dayname(TO_TIMEStamp(STARTED_AT)) in ('Sat','Sun')
THEN 'Weekend'
ELSE 'Businessday'
End As Day_type,

CASE 
WHEN Month(TO_TIMEStamp(STARTED_AT)) in (12,1,2)
 THEN 'Winter'
 WHEN Month(TO_TIMEStamp(STARTED_AT)) in (3,4,5)
 THEN 'Spring'
  WHEN Month(TO_TIMEStamp(STARTED_AT)) in (6,7,8)
 THEN 'Summer'
 ELSE 'Fall'
END As Station_of_year

from 

{{ source('demo', 'bike') }}
WHERE STARTED_AT!= 'Started_at'

)
select * from CTE
