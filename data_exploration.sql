--  هنا نبدأ نفهم شكل البيانات ونكتشف علاقات بين الأعمدة

--  نسبة العملاء اللي تركوا الخدمة
SELECT 
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM telecom_customers;

--  توزيع العملاء حسب الجنس
SELECT gender, COUNT(*) AS total_customers
FROM telecom_customers
GROUP BY gender;

--  تحليل العلاقة بين مدة الاشتراك (tenure) والـ Churn
SELECT 
    CASE 
        WHEN tenure < 12 THEN '0-1 Year'
        WHEN tenure BETWEEN 12 AND 24 THEN '1-2 Years'
        WHEN tenure BETWEEN 25 AND 48 THEN '2-4 Years'
        ELSE '4+ Years'
    END AS tenure_group,
    COUNT(*) AS total,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM telecom_customers
GROUP BY tenure_group
ORDER BY tenure_group;

-- توزيع حسب نوع العقد
SELECT Contract, COUNT(*) AS total,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM telecom_customers
GROUP BY Contract
ORDER BY churn_rate DESC;
