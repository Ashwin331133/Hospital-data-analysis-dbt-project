select
    doctor_id,
    doctor_name,
    specialization,
    department_id,
    joining_date
from {{ source('raw','doctors')}}