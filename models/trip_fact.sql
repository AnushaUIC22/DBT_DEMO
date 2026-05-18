With Trips As
(Select 

Ride_Id, 
Rideable_type,
Date(TO_TIMEStamp(Started_at)) As Trip_date,
Start_statio_id As Start_station_id,
End_Station_Id,
Member_CSual As Member_Casual,
TIMEStampDiff(Seconds,TO_TIMEStamp(STARTED_AT),TO_TIMEStamp(Ended_at)) As Trip_duration

from {{ source('demo', 'bike') }}
Where Ride_id != 'ride_id'
limit 10
) 

Select *
From Trips