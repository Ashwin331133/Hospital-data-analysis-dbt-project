select
    d.department_name,
    avg(a.wait_time_minutes) as average_waiting_time,
    max(a.wait_time_minutes) as max_waiting_time,
    count(a.appointment_id) as total_appointments
from {{ref('fact_appointments')}} a 
join {{ref('dim_departments')}} d 
on a.department_id = d.department_id
group by d.department_name
order by average_waiting_time desc
