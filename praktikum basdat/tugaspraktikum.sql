CREATE TABLE EMPLOYEES(
    EMPLOYEE_ID INT(6) PRIMARY KEY,
    FIRST_NAME VARCHAR(20),
    LAST_NAME VARCHAR(20) NOT NULL,
    EMAIL VARCHAR(25) UNIQUE NOT NULL,
    PHONE_NUMBER VARCHAR(20),
    HIRE_DATE DATE NOT NULL,
    JOB_ID VARCHAR(10) NOT NULL,
    SALARY DECIMAL(8,2),
    COMMISSION_PCT DECIMAL(2,2),
    MANAGER_ID INT(6),
    DEPARTMENT_ID INT(6),
    BONUS VARCHAR(5)
);

CREATE TABLE JOB_HISTORY(
    EMPLOYEE_ID INT(6) NOT NULL,
    START_DATE DATE NOT NULL,
    END_DATE DATE NOT NULL,
    JOB_ID VARCHAR(10),
    DEPARTMENT_ID INT(4),
    PRIMARY KEY (employee_id, start_date)
);  

CREATE TABLE DEPARTMENTS(
    DEPARTMENT_ID INT(4) PRIMARY KEY,
    DEPARTMENT_NAME VARCHAR(30) NOT NULL,
    MANAGER_ID INT(6),
    LOCATION_ID INT(4)
);

CREATE TABLE JOBS(
    JOB_ID VARCHAR(10) PRIMARY KEY,
    JOB_TITLE VARCHAR(35) NOT NULL,
    MIN_SALARY INT(6),
    MAX_SALARY INT(6)
);

CREATE TABLE LOCATIONS(
    LOCATION_ID INT(4) PRIMARY KEY,
    STREET_ADDRESS VARCHAR(40),
    POSTAL_CODE VARCHAR(12),
    CITY VARCHAR(25) NOT NULL,
    STATE_PROVINCE VARCHAR(25),
    COUNTRY_ID CHAR(2)
);

CREATE TABLE COUNTRIES(
    COUNTRY_ID CHAR(2) PRIMARY KEY,
    COUNTRY_NAME VARCHAR(40),
    REGION_ID INT
);

CREATE TABLE REGIONS(
    REGION_ID INT PRIMARY KEY,
    REGION_NAME VARCHAR(25)
);

INSERT INTO regions (region_id, region_name) VALUES
(1, 'Eropa'),
(2, 'Amerika Serikat'),
(3, 'Asia');

INSERT INTO countries (country_id, country_name, region_id) VALUES
('UK', 'United Kingdom', 1),
('US', 'United States', 2),
('ID', 'Indonesia', 3);

INSERT INTO locations (location_id, street_address, postal_code, city, state_province, country_id) VALUES
(1000, '221B Baker Street', 'NW1 6XE', 'London', 'London', 'UK'),
(2000, '1600 Amphitheatre Pkwy', '94043', 'Mountain View', 'California', 'US'),
(3000, 'Jl. Merdeka 10', '40111', 'Bogor', 'Jawa Barat', 'ID');

INSERT INTO jobs (job_id, job_title, min_salary, max_salary) VALUES
('DEV01', 'Software Developer', 400000, 800000),
('MGR01', 'Project Manager', 700000, 920000),
('HR01', 'HR Specialist', 300000, 600000);

INSERT INTO departments (department_id, department_name, manager_id, location_id) VALUES
(10, 'Development', 101, 1000),
(20, 'Human Resources', 102, 3000),
(30, 'Management', 103, 2000);

INSERT INTO employees (employee_id, first_name, last_name, email, phone_number, hire_date, job_id, salary, commission_pct, manager_id, department_id, bonus) VALUES
(101, 'Alice', 'Morgan', 'alice.morgan@example.com', '082297732458', '2021-01-10', 'DEV01', 650000, 0.05, 103, 10, NULL),
(102, 'Bob', 'Henderson', 'bob.henderson@example.com', '082122482658', '2020-07-15', 'HR01', 450000, NULL, 103, 20, '30000'),
(103, 'Charles', 'Kent', 'charles.kent@example.com', '083344568823', '2018-03-20', 'MGR01', 900000, NULL, NULL, 30, NULL);

INSERT INTO job_history (employee_id, start_date, end_date, job_id, department_id) VALUES
(101, '2020-01-01', '2021-01-10', 'HR01', 20),
(102, '2019-05-01', '2020-07-15', 'DEV01', 10),
(103, '2017-02-01', '2018-03-20', 'HR01', 20);








