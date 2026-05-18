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
    limit 10
),

Daily_weather_agg As
(Select
Daily_weather,
weather,
count(weather),
ROW_NUMBER() OVER (PARTITION BY Daily_weather ORDER BY count(weather) DESC) AS row_number


from Daily_weather
group by Daily_weather, weather
)

Select * from 
Daily_weather_agg