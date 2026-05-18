With BIKE As
(Select 
Distinct
Start_statio_id As Station_id,
Start_Station_name,
Start_lat,
Start_lng

from {{ source('demo', 'bike') }}
Where Ride_id != 'ride_id'

)
Select * from bike