-- Health-insurance cost drivers: segmentation queries (SQLite). Table: policies(age,sex,bmi,children,smoker,region,charges)
-- 1. Cost share by smoking status
SELECT smoker, COUNT(*) AS policies, ROUND(AVG(charges)) AS avg_charge, ROUND(SUM(charges)) AS total,
       ROUND(100.0*SUM(charges)/(SELECT SUM(charges) FROM policies),1) AS pct_of_cost
FROM policies GROUP BY smoker;
-- 2. Smoking x BMI band
SELECT smoker,
       CASE WHEN bmi<25 THEN 'Under 25' WHEN bmi<30 THEN '25-29.9' ELSE '30+' END AS bmi_band,
       COUNT(*) AS policies, ROUND(AVG(charges)) AS avg_charge
FROM policies GROUP BY 1,2 ORDER BY 1,2;
-- 3. Age band
SELECT CASE WHEN age<30 THEN '18-29' WHEN age<40 THEN '30-39' WHEN age<50 THEN '40-49' ELSE '50+' END AS age_band,
       COUNT(*) AS policies, ROUND(AVG(charges)) AS avg_charge
FROM policies GROUP BY 1;
