select
    d.department_name,
    sum(t.treatment_cost) as total_revenue,
    count(t.treatment_id) as total_treatments
from {{ ref('fact_treatments') }} t

join {{ ref('fact_appointments') }} a
    on t.appointment_id = a.appointment_id

join {{ ref('dim_departments') }} d
    on a.department_id = d.department_id

group by
    d.department_name

order by
    total_revenue desc