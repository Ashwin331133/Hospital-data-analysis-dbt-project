select
    appointment_id,
    patient_id,
    doctor_id,
    department_id,
    appointment_date,
    status,
    wait_time_minutes
from {{source('raw','appointments')}}