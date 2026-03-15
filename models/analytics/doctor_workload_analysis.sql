

select
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    count(a.appointment_id) as total_appointments,
    avg(a.wait_time_minutes) as avg_wait_time
from {{ ref('fact_appointments') }} a
join {{ ref('dim_doctors') }} d
    on a.doctor_id = d.doctor_id
group by
    d.doctor_id,
    d.doctor_name,
    d.specialization