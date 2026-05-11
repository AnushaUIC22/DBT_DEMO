select * from 
{{ ref('my_second_dbt_model') }}

limi 10