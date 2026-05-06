-- Treatment Insights

-- Most frequent treatment

Select treatment_type,
count(*) as total_treatments 
from treatments
group by treatment_type
order by total_treatments desc;

-- Treatment distribution by doctors

Select d.doctor_id,
d.first_name,
d.last_name,
d.specialization,
count(t.treatment_id) as total_treatments
from doctors d join appointments a 
on d.doctor_id = a.doctor_id
join treatments t 
on a.appointment_id = t.appointment_id
group by d.doctor_id, d.first_name, d.last_name, d.specialization
order by total_treatments desc;

-- Patients with frequent treatments

select p.patient_id,
p.first_name,
p.last_name,
count(t.treatment_id) as total_treatments
from patients p join appointments a
on p.patient_id = a.patient_id
join treatments t
on a.appointment_id = t.appointment_id
group by p.patient_id, p.first_name, p.last_name
order by total_treatments desc;