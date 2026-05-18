{{ config(materialized='table') }}

WITH Daily_weather As(

    Select
    
    date(time) as Daily_weather,
    weather,
    temp,
    pressure,
    humidity,
    clouds
    
     from 
    {{ source('demo', 'weather') }}
    --limit 10
),

Daily_weather_agg As
(Select
Daily_weather,
weather,
--ROW_NUMBER() OVER (PARTITION BY Daily_weather ORDER BY count(weather) DESC) AS row_number
round(avg(temp),2) As Avg_Temp,
avg(pressure) As Avg_Pressure,
avg(humidity) As Avg_humidity,
avg(clouds) As avg_clouds

from Daily_weather
group by Daily_weather, weather
qualify ROW_NUMBER() OVER (PARTITION BY Daily_weather ORDER BY count(weather) DESC) = 1
)

Select * from 
Daily_weather_agg