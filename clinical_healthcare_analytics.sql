USE clinical_healthcare;

SELECT COUNT(*)
FROM clinical_healthcare_analytics
LIMIT 10;

DESCRIBE clinical_healthcare_analytics;

SELECT sex,
COUNT(*) AS patient_count
FROM clinical_healthcare_analytics
GROUP BY SEX;

USE clinical_healthcare;

SELECT
    age_group,
    COUNT(*) AS patient_count
FROM (
    SELECT
        CASE
            WHEN age < 18 THEN 'Under 18'
            WHEN age < 30 THEN '18-29'
            WHEN age < 45 THEN '30-44'
            WHEN age < 60 THEN '45-59'
            ELSE '60+'
        END AS age_group,
        CASE
            WHEN age < 18 THEN 1
            WHEN age < 30 THEN 2
            WHEN age < 45 THEN 3
            WHEN age < 60 THEN 4
            ELSE 5
        END AS sort_order
    FROM clinical_healthcare_analytics
) AS age_data
GROUP BY age_group, sort_order
ORDER BY sort_order;


USE clinical_healthcare;

SELECT
    COUNT(*) AS total_patients,

    COUNT(CASE WHEN diabetes = 1 THEN 1 END)
        AS diabetes_patients,

    ROUND(
        COUNT(CASE WHEN diabetes = 1 THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS diabetes_percentage,

    COUNT(CASE WHEN hypertension = 1 THEN 1 END)
        AS hypertension_patients,

    ROUND(
        COUNT(CASE WHEN hypertension = 1 THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS hypertension_percentage

FROM clinical_healthcare_analytics;

USE clinical_healthcare;

SELECT
    diagnosis,
    COUNT(*) AS patient_count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM clinical_healthcare_analytics),
        2
    ) AS patient_percentage
FROM clinical_healthcare_analytics
GROUP BY diagnosis
ORDER BY patient_count DESC;

USE clinical_healthcare;

SELECT
    diagnosis,
    COUNT(*) AS patient_count,
    ROUND(AVG(bmi), 2) AS average_bmi,
    ROUND(AVG(glucose), 2) AS average_glucose,
    ROUND(AVG(cholesterol), 2) AS average_cholesterol,
    ROUND(AVG(creatinine), 2) AS average_creatinine,
    ROUND(AVG(systolic_bp), 2) AS average_systolic_bp,
    ROUND(AVG(diastolic_bp), 2) AS average_diastolic_bp
FROM clinical_healthcare_analytics
GROUP BY diagnosis
ORDER BY patient_count DESC;

USE clinical_healthcare;

SELECT
    diagnosis,
    COUNT(*) AS total_patients,

    COUNT(CASE
        WHEN readmission_30d = 1 THEN 1
    END) AS readmitted_patients,

    ROUND(
        COUNT(CASE WHEN readmission_30d = 1 THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS readmission_rate,

    COUNT(CASE
        WHEN mortality = 1 THEN 1
    END) AS deaths,

    ROUND(
        COUNT(CASE WHEN mortality = 1 THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS mortality_rate

FROM clinical_healthcare_analytics
GROUP BY diagnosis
ORDER BY mortality_rate DESC;


USE clinical_healthcare;

SELECT
    age_group,
    COUNT(*) AS total_patients,

    ROUND(
        COUNT(CASE WHEN readmission_30d = 1 THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS readmission_rate,

    ROUND(
        COUNT(CASE WHEN mortality = 1 THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS mortality_rate

FROM (
    SELECT
        CASE
            WHEN age < 18 THEN 'Under 18'
            WHEN age < 30 THEN '18-29'
            WHEN age < 45 THEN '30-44'
            WHEN age < 60 THEN '45-59'
            ELSE '60+'
        END AS age_group,

        CASE
            WHEN age < 18 THEN 1
            WHEN age < 30 THEN 2
            WHEN age < 45 THEN 3
            WHEN age < 60 THEN 4
            ELSE 5
        END AS sort_order,

        readmission_30d,
        mortality

    FROM clinical_healthcare_analytics
) AS age_data

GROUP BY age_group, sort_order
ORDER BY sort_order;

USE clinical_healthcare;

SELECT
    COUNT(*) AS total_patients,
    ROUND(AVG(age), 2) AS average_age,
    ROUND(AVG(bmi), 2) AS average_bmi,
    ROUND(AVG(glucose), 2) AS average_glucose,

    ROUND(
        COUNT(CASE WHEN readmission_30d = 1 THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS overall_readmission_rate,

    ROUND(
        COUNT(CASE WHEN mortality = 1 THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS overall_mortality_rate

FROM clinical_healthcare_analytics;

