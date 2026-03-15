select
    patient_id,
    first_name,
    last_name,
    gender,
    date_of_birth,
    city,
    registration_date
from {{source('raw','patients')}}