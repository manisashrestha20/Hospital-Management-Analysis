-- Appointment Analysis

-- Daily appointment trend

Select appointment_date, count(*) as count 
from appointments 
group by appointment_date;

-- Monthly appointment trend

Select date_format(appointment_date, '%Y-%M') AS months,
count(*) as total_appointments 
from appointments
GROUP BY YEAR(appointment_date), MONTH(appointment_date), months
ORDER BY YEAR(appointment_date), MONTH(appointment_date);

-- Peak hospital hours

SELECT 
DATE_FORMAT(appointment_time, '%l %p') AS clock_time, 
COUNT(*) AS total_appointments
FROM appointments
GROUP BY clock_time
ORDER BY HOUR(MIN(appointment_time));

-- peak days(busy vs slow)

Select 
Dayname(appointment_date) as day_of_week,
count(*) as total_appointments 
from appointments
group by day_of_week
order by total_appointments desc;

-- Appointment distribution per doctor

Select d.doctor_id, 
d.first_name, 
d.last_name, 
d.specialization,
count(a.appointment_id) as total_appointments
from doctors d join appointments a 
on d.doctor_id = a.doctor_id 
group by d.doctor_id, d.first_name, d.last_name, d.specialization 
order by total_appointments desc;
