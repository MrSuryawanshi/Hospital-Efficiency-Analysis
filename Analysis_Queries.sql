
-- Before Initiating the project create some indexes to improve the speed of data retrival operations 
CREATE INDEX PT ON PATIENTS (PATIENT_ID, FIRST_NAME, LAST_NAME, GENDER, DATE_OF_BIRTH, CITY, INSURANCE_PROVIDER, EMAIL , CONTACT_NO, REGISTRATION_DATE, INSURANCE_NO)
CREATE INDEX Dr ON DOCTORS ( DOCTOR_ID, FIRST_NAME, LAST_NAME, SPECIALIZATION, YEARS_OF_EXPERIENCE, HOSPITAL_BRANCH )
CREATE INDEX APT ON APPOINTMENTS (appointment_id , PATIENT_ID, DOCTOR_ID, appointment_DATE, REASON_FOR_VISIT,STATUS)
CREATE INDEX BILL ON BILLING  (BILL_ID, PATIENT_ID, TREATMENT_ID, BILL_DATE, AMOUNT, payment_status, PAYMENTT_METHOD)
CREATE INDEX TREAT ON TREATMENT (TREATMENT_ID ,appointment_id, TREATMENT_TYPE, COST, DESCRIPTTION, TREATMENT_DATE)


-- 1.Retrive the list of all patients to check our volume.alter.
SELECT 
    *
FROM
    Patients;

-- 2."Pull a list of female patients.
SELECT 
    *
FROM
    patients
WHERE
    gender = 'F';

-- 3.Identify our senior doctors. List those with more than 10 years of experience.
SELECT 
    *
FROM
    doctors
WHERE
    years_of_experience >= 10;

-- 4.Check the schedule for October 15, 2023. Are there any appointments scheduled?
SELECT 
    *
FROM
    appointments
WHERE
    appointment_date = '2023-10-15';

-- 5.We are reviewing our pricing. List all treatments sorted from most expensive to least.
SELECT 
    *
FROM
    treatment
ORDER BY cost DESC;

-- 6.We need to contact patients with 'HealthIndia' insurance. Find them.
SELECT 
    *
FROM
    patients
WHERE
    insurance_provider = 'HealthIndia';

-- 7.What different medical specializations do we currently cover in this hospital?
SELECT DISTINCT
    specialization
FROM
    doctors;

-- 8.What is our total registered patient count?
SELECT 
    COUNT(*)
FROM
    patients;
 
-- 9.Count how many doctors we have in each specialization.
SELECT 
    SPECIALIZATION, COUNT(DOCTOR_ID)
FROM
    DOCTORS
GROUP BY SPECIALIZATION;

-- 10.What is the average cost of a each treatment_type in our hospital?
SELECT 
    treatment_type, AVG(COST) AS Avg_cost
FROM
    TREATMENT
GROUP BY treatment_type;

-- 11.What is the experience gap? Find the minimum and maximum years of experience among our staff.
SELECT 
    MIN(YEARS_OF_EXPERIENCE), MAX(YEARS_OF_EXPERIENCE)
FROM
    doctors;

-- 12.Which insurance providers drive the most volume? List those with more than 20 patients.
SELECT 
    INSURANCE_PROVIDER, COUNT(INSURANCE_PROVIDER) AS total_count
FROM
    PATIENTS
GROUP BY INSURANCE_PROVIDER
HAVING COUNT(INSURANCE_PROVIDER) > 15;

-- 13.How much revenue is currently stuck in 'Pending' status? 
SELECT 
    payment_status, SUM(AMOUNT)
FROM
    billing
WHERE
    payment_status = 'pending'
GROUP BY payment_status;


-- 14.Generate a daily schedule showing Appointment ID, Date, Patient Name, and Doctor Name.
SELECT 
    A.APPOINTMENT_ID,
    A.APPOINTMENT_DATE,
    P.FIRST_NAME AS PATIENT_FIRSTNAME,
    P.LAST_NAME AS PATIENT_LASTNAME,
    D.FIRST_NAME AS DOCTOR_FIRSTNAME,
    D.LAST_NAME AS DOCTOR_LASTNAME
FROM
    APPOINTMENTS A
        JOIN
    PATIENTS P ON A.PATIENT_ID = P.PATIENT_ID
        JOIN
    DOCTORS D ON A.DOCTOR_ID = D.DOCTOR_ID;

-- 15.We want to see patient engagement. List all patients and their appointment dates, even if they have never visited.
SELECT 
    A.APPOINTMENT_ID,
    P.PATIENT_ID,
    A.APPOINTMENT_DATE,
    P.FIRST_NAME AS PATIENT_FIRSTNAME,
    P.LAST_NAME AS PATIENT_LASTNAME
FROM
    APPOINTMENTS A
        LEFT JOIN
    PATIENTS P ON A.PATIENT_ID = P.PATIENT_ID;

-- 16.Audit trail: Show me the Patient Name, the Treatment they received, and the Doctor who prescribed it.
SELECT 
    P.FIRST_NAME AS PATIENT_FIRSTNAME,
    P.LAST_NAME AS PATIENT_LASTNAME,
	D.FIRST_NAME AS DOCTOR_FIRSTNAME,
    D.LAST_NAME AS DOCTOR_LASTNAME,
    T.TREATMENT_TYPE
FROM
    TREATMENT T
        JOIN
    APPOINTMENTS A ON T.APPOINTMENT_ID = A.APPOINTMENT_ID
        JOIN
    PATIENTS P ON A.PATIENT_ID = P.PATIENT_ID
        JOIN
    DOCTORS D ON A.DOCTOR_ID = D.DOCTOR_ID;

-- 17.Find doctors who have the same specialization so we can create backup shifts.
SELECT 
    d1.first_name AS doctor_1,
    d2.first_name AS doctor_2,
    d1.specialization
FROM
    doctors d1
        JOIN
    doctors d2 ON d1.specialization = d2.specialization
        AND d1.doctor_id <> d2.doctor_id;

-- 18.Who is our 'VIP' patient? Find the details of the patient with the single highest bill.
SELECT 
    P.*, B.AMOUNT
FROM
    PATIENTS P
        JOIN
    BILLING B ON P.PATIENT_ID = B.PATIENT_ID
ORDER BY B.AMOUNT DESC
LIMIT 1;

-- 19.Resource optimization: List all doctors who have zero appointments assigned.
SELECT 
    FIRST_NAME, LAST_NAME
FROM
    DOCTORS
WHERE
    DOCTOR_ID NOT IN (SELECT DISTINCT
            DOCTOR_ID
        FROM
            APPOINTMENTS);

-- 20.Cost Control: Find all treatments that cost more than the average for that specific treatment type.
SELECT 
    TREATMENT_TYPE, COST
FROM
    TREATMENT
WHERE
    COST > (SELECT 
            AVG(COST)
        FROM
            TREATMENT);


-- 21.Patient Retention: Number each patient's visits chronologically (1st visit, 2nd visit, etc.).
SELECT 
PATIENT_ID,
 APPOINTMENT_DATE, 
ROW_NUMBER() OVER (PARTITION BY PATIENT_ID ORDER BY APPOINTMENT_DATE) AS VISIT_ORDER 
FROM APPOINTMENTS;
    
-- 22.Performance Review: Rank doctors based on the volume of appointments they handle.
SELECT 
    DOCTOR_ID, 
        COUNT(APPOINTMENT_ID), 
     RANK() OVER (ORDER BY COUNT(APPOINTMENT_ID) DESC)
                 FROM APPOINTMENTS
            GROUP BY DOCTOR_ID;

-- 23.Top Procedures: List the top 3 most expensive treatments we offer.
 SELECT * FROM (
    SELECT treatment_type, cost,
           DENSE_RANK() OVER (ORDER BY cost DESC) AS cost_rank
    FROM treatment
) t
WHERE cost_rank <= 3;
 

-- 24.Cash Flow: Show the cumulative revenue (running total) collected over time.
SELECT
     BILL_DATE, AMOUNT , 
              SUM(AMOUNT) OVER ( ORDER BY BILL_DATE) AS CUMULATIVE_REVENUE
		FROM BILLING 
WHERE PAYMENT_STATUS = 'PAID';

-- 25.Identify Frequent Flyers: Find patients who have visited more than 3 times.
WITH patient_visit  AS
( SELECT PATIENT_ID, 
    COUNT(PATIENT_ID) AS COUNT_OF_VISIT
     FROM APPOINTMENTS
		GROUP BY PATIENT_ID  )

SELECT 
    P.FIRST_NAME, P.LAST_NAME, PV.COUNT_OF_VISIT
FROM
    PATIENTS P
        JOIN
    PATIENT_VISIT PV ON P.PATIENT_ID = PV.PATIENT_ID
WHERE
    PV.COUNT_OF_VISIT > 3
ORDER BY PV.COUNT_OF_VISIT DESC;
 
--  26.Yearly Trends: Extract the year from the appointment date for reporting.
SELECT 
    appointment_id, YEAR(appointment_date) AS appointment_year
FROM
    Appointments;

-- 27.Data Standardization: Format all patient names as 'LASTNAME, FIRSTNAME' in uppercase.
SELECT 
    UPPER(CONCAT(FIRST_NAME, '  ', LAST_NAME)) AS patient_fullname
FROM
    PATIENTS;

-- 28.Contact Audit: List patient emails, replacing missing ones with 'No Email'.
SELECT 
    COALESCE(EMAIL, 'NO_EMAIL')
FROM
    PATIENTS;
SELECT 
    *
FROM
    PATIENTS;

-- 29.Security Access: Generate a combined list of ALL people (doctors and patients) entering the building
SELECT 
    FIRST_NAME, LAST_NAME, 'PATIENT' AS TYPE
FROM
    PATIENTS 
UNION SELECT 
    FIRST_NAME, LAST_NAME, 'DOCTOR' AS TYPE
FROM
    DOCTORS;


-- 30.System Update: Automatically mark all past 'Scheduled' appointments as 'Completed'.
SET SQL_SAFE_UPDATES = 0;

UPDATE appointments 
SET 
    status = 'Completed'
WHERE
    appointment_date < CURDATE()
        AND status = 'Scheduled';
SELECT 
    *
FROM
    APPOINTMENTS;
