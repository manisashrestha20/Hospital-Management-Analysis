-- Doctors Performance 

-- Doctors that handle the most appointments

select 
d.doctor_id, 
d.first_name, 
d.last_name,
count(a.appointment_id) as total_appointments 
from doctors d join appointments a 
on d.doctor_id = a.doctor_id 
group by d.doctor_id, d.first_name, d.last_name
order by total_appointments desc;

-- Doctors that perform most treatments

select 
d.doctor_id, 
d.first_name, 
d.last_name,
count(t.treatment_id) as total_treatments
from doctors d join appointments a 
on d.doctor_id = a.doctor_id
join treatments t
on a.appointment_id = t.appointment_id
group by d.doctor_id, d.first_name, d.last_name
order by total_treatments desc;

-- Are some doctors underutilized?

SELECT 
d.doctor_id, 
d.first_name, 
d.last_name, 
COUNT(a.appointment_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name
HAVING total_appointments < 15
ORDER BY total_appointments ASC;

-- Doctors that sees the most unique patients
SELECT 
d.doctor_id, 
d.first_name, 
d.last_name, 
COUNT(DISTINCT a.patient_id) AS unique_patients_seen
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name
ORDER BY unique_patients_seen DESC;

