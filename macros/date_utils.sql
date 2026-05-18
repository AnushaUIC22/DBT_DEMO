


{% macro get_season(x)%}
CASE 
    WHEN Month(TO_TIMEStamp({{x}})) in (12,1,2)
    THEN 'Winter'
    WHEN Month(TO_TIMEStamp({{x}})) in (3,4,5)
    THEN 'Spring'
    WHEN Month(TO_TIMEStamp({{x}})) in (6,7,8)
    THEN 'Summer'
    ELSE 'Fall'
END 

{% endmacro%}

{%macro get_day(x)%}

CASE
WHEN
Dayname(TO_TIMEStamp({{x}})) in ('Sat','Sun')
THEN 'Weekend'
ELSE 'Businessday'
End 
{%endmacro%}