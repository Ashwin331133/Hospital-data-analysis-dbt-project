select
    treatment_id,
    appointment_id,
    treatment_type,
    treatment_cost,
    treatment_date
from {{source('raw','treatments')}}