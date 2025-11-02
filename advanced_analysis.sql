--  هنا نحلل بشكل أعمق ونشوف الأنماط اللي بتأثر على الـ Churn

--  هل الناس اللي بيدفعوا شهري أكتر بيسيبوا أكتر؟
SELECT 
    CASE 
        WHEN MonthlyCharges < 40 THEN '< 40$'
        WHEN MonthlyCharges BETWEEN 40 AND 70 THEN '40-70$'
        ELSE '> 70$'
    END AS charge_range,
    COUNT(*) AS total,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM telecom_customers
GROUP BY charge_range
ORDER BY churn_rate DESC;

--  تحليل تأثير نوع الإنترنت على الـ Churn
SELECT InternetService,
       COUNT(*) AS total,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM telecom_customers
GROUP BY InternetService
ORDER BY churn_rate DESC;

--  نعرف أكتر العملاء المعرّضين للترك (High-Risk Segments)
SELECT Contract, PaymentMethod, PaperlessBilling,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM telecom_customers
GROUP BY Contract, PaymentMethod, PaperlessBilling
ORDER BY churn_rate DESC
LIMIT 10;
