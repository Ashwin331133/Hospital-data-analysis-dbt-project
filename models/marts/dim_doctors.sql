select
    doctor_id,
    doctor_name,
    specialization,
    department_id,
    joining_date
from {{ref('stg_doctors')}}