select
    department_id,
    department_name,
    hospital_branch
from {{source('raw','departments')}}