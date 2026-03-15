select
    treatment_id,
    appointment_id,
    treatment_type,
    treatment_cost,
    treatment_date
from {{ref('stg_treatments')}}