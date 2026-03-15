select
    department_id,
    department_name,
    hospital_branch
from {{ref('stg_departments')}}