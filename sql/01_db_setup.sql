create table appointments(
appointment_id CHAR(4) PRIMARY KEY,
patient_id CHAR(4),
doctor_id CHAR(4),
appointment_date DATE,
appointment_time Time,
reason_for_visit VARCHAR(50),
status VARCHAR(20)
);

LOAD DATA INFILE "F:/Hospital Management Dataset/csv/appointments.csv"
INTO TABLE appointments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS;

select * from appointments;

create table billing(
bill_id CHAR(4) PRIMARY KEY,
patient_id CHAR(4),
treatment_id CHAR(4),
bill_date DATE,
amount DECIMAL(10,2),
payment_method VARCHAR(20),
payment_status VARCHAR(20)
);

Load Data infile "F:/Hospital Management Dataset/csv/billing.csv"
into table billing
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select * from billing;

create table doctors(
doctor_id CHAR(4) PRIMARY KEY,
first_name VARCHAR(25),
last_name VARCHAR(25),
phone_number VARCHAR(15),
years_experience int,
hospital_branch VARCHAR(50),
email VARCHAR(100)
);

Alter table doctors 
add column specialization VARCHAR(20) 
AFTER last_name;

Load data infile "F:/Hospital Management Dataset/csv/doctors.csv"
into table doctors 
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select * from doctors;

create table patients(
patient_id CHAR (4) PRIMARY KEY,
first_name VARCHAR(25),
last_name VARCHAR(25),
gender CHAR(1),
date_of_birth DATE,
contact_number VARCHAR(15),
address VARCHAR(50),
registration_date DATE,
insurance_provider VARCHAR(50),
insurance_number VARCHAR(50),
email VARCHAR(100)
);

Load data infile "F:/Hospital Management Dataset/csv/patients.csv"
into table patients 
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select * from patients;

create table treatments(
treatment_id CHAR(4) PRIMARY KEY,
appointment_id CHAR(4),
treatment_type VARCHAR(25),
descriptions VARCHAR(50),
cost DECIMAL(10,2),
treatment_date DATE
);

Load data infile "F:/Hospital Management Dataset/csv/treatments.csv"
into table treatments 
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select * from treatments;