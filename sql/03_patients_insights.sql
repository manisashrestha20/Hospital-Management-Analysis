-- Patient Insights

-- Unique patient visted

select 
count(distinct patient_id) as unique_patient
from appointments; 

-- Repeat patients vs new patients

Select patient_id, count(*) as visits
from appointments group by patient_id
having visits > 1;

-- common treatments
select treatment_type, count(*) as count
from treatments group by treatment_type 
order by count desc;


