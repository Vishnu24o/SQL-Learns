-- Create the HospitalDB database
CREATE DATABASE IF NOT EXISTS HospitalDB2;

USE HospitalDB2;

-- Create the patient table
CREATE TABLE patient2 (
    patientid INT PRIMARY KEY AUTO_INCREMENT,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    dateofbirth DATE,
    gender ENUM('Male', 'Female', 'Other'),
    contactnumber VARCHAR(15),
    email VARCHAR(100)
);

-- Create the doctor table
CREATE TABLE doctor2 (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    contact_number VARCHAR(20),
    email VARCHAR(100),
    UNIQUE (email)
);

-- Create the appointment table
CREATE TABLE appointment2 (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patientid INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    medicaldiagnosis TEXT,
    FOREIGN KEY (patientid) REFERENCES patient2(patientid),
    FOREIGN KEY (doctor_id) REFERENCES doctor2(doctor_id)
);

-- Insert data into the doctor table
INSERT INTO doctor2 (first_name, last_name, specialization, contact_number, email)
VALUES
  ('Alice', 'Johnson', 'Cardiologist', '5551234567', 'alice.johnson@example.com'),
  ('Robert', 'Brown', 'Dermatologist', '5559876543', 'robert.brown@example.com'),
  ('Meredith', 'Palmer', 'Psychiatrist', '5553334444', 'meredith.palmer@example.com'),
  ('Stanley', 'Hudson', 'Endocrinologist', '5557778888', 'stanley.hudson@example.com');
  
INSERT INTO patient2 (firstname, lastname, dateofbirth, gender, contactnumber, email)
VALUES
('John', 'Smith', '1985-02-14', 'Male', '9876543210', 'john.smith@example.com'),
('Anita', 'Rao', '1992-08-30', 'Female', '9123456780', 'anita.rao@example.com'),
('Michael', 'Lee', '1978-11-22', 'Male', '9988776655', 'michael.lee@example.com'),
('Sara', 'Khan', '1995-05-09', 'Female', '9090909090', 'sara.khan@example.com'),
('David', 'Hill', '1983-01-17', 'Male', '9876501234', 'david.hill@example.com'),
('Lisa', 'Wong', '1990-03-12', 'Female', '9988001122', 'lisa.wong@example.com'),
('Robert', 'Brown', '1987-10-01', 'Male', '8899776655', 'robert.brown@example.com'),
('Ayesha', 'Patel', '1998-04-20', 'Female', '7778889990', 'ayesha.patel@example.com'),
('Chen', 'Wei', '1981-12-05', 'Male', '9991112223', 'chen.wei@example.com'),
('Carlos', 'Diaz', '1993-07-15', 'Male', '9099553311', 'carlos.diaz@example.com');
SELECT * FROM appointment2;


INSERT INTO appointment2 (patientid, doctor_id, appointment_date, medicaldiagnosis)
VALUES
(1, 1, '2025-01-10 10:00:00', 'Chest pain and shortness of breath'),
(2, 2, '2025-01-11 11:30:00', 'Skin rash and itching'),
(3, 3, '2025-01-12 09:15:00', 'Anxiety and sleep issues'),
(4, 4, '2025-01-13 14:45:00', 'Thyroid disorder follow-up'),
(5, 1, '2025-01-14 16:00:00', 'High blood pressure check'),
(6, 2, '2025-01-15 13:30:00', 'Acne treatment review'),
(7, 3, '2025-01-16 10:45:00', 'Stress and depression counseling'),
(8, 4, '2025-01-17 15:20:00', 'Hormonal imbalance evaluation'),
(9, 1, '2025-01-18 12:00:00', 'Irregular heartbeat monitoring'),
(10, 3, '2025-01-19 11:00:00', 'Memory loss assessment');
show tables;

select * from doctor2;
select * from patient2;
select * from appointment2;

create view male_patient as 
select firstname, gender from patient2
where gender="Male";
select * from male_patient;

with male_patient as (
select firstname, gender from patient2
where gender="Male")
select * from male_patient;

## create a CTE for counting total appoitment
with appoitment_count as (
select count(appointment_id) from appointment2)
select * from appoitment_count;

## index: similar to book index, while searching or finding result from table we directly jump at that place by using indexes similary to book page number.
## adv: improve code readability, increse speed of query execution.

create index patient_idx on patient2(patientid);
select firstname, lastname, gender from patient2
where gender="Male";


with appoitment_counts as (
select doctor2.first_name, count(appointment2.appointment_id) from doctor2
join appointment2 on 
doctor2.doctor_id=appointment2.doctor_id
group by doctor2.first_name) 
select * from appoitment_counts;

create index idex on doctor2(doctor_id);
create index idex2 on appointment2(appointment_id);
with appoitment_counts as (
select doctor2.first_name, count(appointment2.appointment_id) from doctor2
join appointment2 on 
doctor2.doctor_id=appointment2.doctor_id
group by doctor2.first_name) 
select * from appoitment_counts;


##TCL: Used to manage transaction in a DB
-- commit, savepoint, rollback
create table emp(emp_id int, name varchar(30), dept varchar(30), salary int);
insert into emp values (1,"aditya","CS", 43000), (2,"vishnu", "IT", 42000), (3,"ashwini", "sales", 35000);
select * from emp;


##rename table emp to workers
rename table emp to workers;
rename table workers to emp;

##DCL(DATA CONTROL LANGUAGE) COMMAND
## GRANT & REVOKE

create user vishnu identified by "8928";
grant select on emp to vishnu;
show grants;