select
    appointment_id,
    patient_id,
    doctor_id,
    department_id,
    appointment_date,
    status,
    wait_time_minutes
from {{ref('stg_appointments')}}