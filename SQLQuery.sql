SELECT * FROM healthcare_dataset 

-- 1. The Cleaning Layer
CREATE VIEW Healthcare_Cleaned AS
SELECT 
    TRIM(Name) AS Patient_Name,
    Age,
    -- Create Age Buckets for easier grouping in Power BI
    CASE 
        WHEN Age < 18 THEN '0-17'
        WHEN Age BETWEEN 18 AND 35 THEN '18-35'
        WHEN Age BETWEEN 36 AND 55 THEN '36-55'
        ELSE '56+' 
    END AS Age_Group,
    Gender,
    Blood_Type,
    Medical_Condition,
    Date_of_Admission,
    Discharge_Date,
    -- Calculate Length of Stay (LOS) in days
    DATEDIFF(day, Date_of_Admission, Discharge_Date) AS Length_of_Stay,
    Doctor,
    Hospital,
    Insurance_Provider,
    -- Ensure billing is never negative (Data Integrity)
    CASE WHEN Billing_Amount < 0 THEN 0 ELSE Billing_Amount END AS Billing_Amount,
    Admission_Type,
    Medication,
    Test_Results
FROM healthcare_dataset
WHERE Date_of_Admission <= Discharge_Date; -- Removes rows with errors where discharge is before admission
GO

-- 2.The Data Modeling Layer 
-- Create the Patient Dimension
CREATE TABLE Dim_Patient (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    Patient_Name NVARCHAR(100),
    Gender NVARCHAR(20),
    Blood_Type NVARCHAR(10)
);

INSERT INTO Dim_Patient (Patient_Name, Gender, Blood_Type)
SELECT DISTINCT Patient_Name, Gender, Blood_Type FROM Healthcare_Cleaned;

-- Create the Hospital/Provider Dimension
CREATE TABLE Dim_Hospital (
    HospitalID INT IDENTITY(1,1) PRIMARY KEY,
    Hospital_Name NVARCHAR(100),
    Insurance_Provider NVARCHAR(100)
);

INSERT INTO Dim_Hospital (Hospital_Name, Insurance_Provider)
SELECT DISTINCT Hospital, Insurance_Provider FROM Healthcare_Cleaned;

-- Create the Fact Table
CREATE TABLE Fact_Medical_Encounters (
    EncounterID INT IDENTITY(1,1) PRIMARY KEY,
    Patient_Name NVARCHAR(100), -- To link back
    Admission_Date DATE,
    Discharge_Date DATE,
    Medical_Condition NVARCHAR(100),
    Billing_Amount DECIMAL(18,2),
    Length_of_Stay INT,
    Admission_Type NVARCHAR(50),
    Test_Results NVARCHAR(50)
);
INSERT INTO Fact_Medical_Encounters 
SELECT Patient_Name, Date_of_Admission, Discharge_Date, Medical_Condition, Billing_Amount, Length_of_Stay, Admission_Type, Test_Results 
FROM Healthcare_Cleaned;

-- 3.Reporting Query (Power BI Connection)
SELECT 
    f.EncounterID,
    P.Patient_Name,
    p.Gender,
    p.Blood_Type,
    f.Medical_Condition,
    f.Admission_Date,
    f.Discharge_Date,
    f.Length_of_Stay,
    f.Billing_Amount,
    f.Admission_Type,
    f.Test_Results,
    -- Add a 'Financial Health' indicator
   CASE 
        WHEN f.Billing_Amount > 20000 THEN 'High Cost'
        WHEN f.Billing_Amount BETWEEN 5000 AND 20000 THEN 'Medium Cost'
        ELSE 'Low Cost'
    END AS Cost_Category
FROM Fact_Medical_Encounters f
JOIN Dim_Patient p ON f.Patient_Name = p.Patient_Name;

--  Add the column to the Fact table
ALTER TABLE Fact_Medical_Encounters 
ADD Hospital NVARCHAR(100);

-- Pull the hospital names from your cleaned view into the Fact table
-- We match them using the Patient_Name and Admission_Date
UPDATE f
SET f.Hospital = v.Hospital
FROM Fact_Medical_Encounters f
JOIN Healthcare_Cleaned v ON f.Patient_Name = v.Patient_Name 
                           AND f.Admission_Date = v.Date_of_Admission;
--  Add Hospital Name and Hospital ID columns to the Fact table
ALTER TABLE Fact_Medical_Encounters 
ADD HospitalID INT;
--  Pull the hospital names and IDs into the Fact table

UPDATE f
SET 
    f.HospitalID = dh.HospitalID
FROM Fact_Medical_Encounters f
JOIN Healthcare_Cleaned v 
    ON f.Patient_Name = v.Patient_Name 
   AND f.Admission_Date = v.Date_of_Admission
JOIN Dim_Hospital dh 
    ON v.Hospital = dh.Hospital_Name;