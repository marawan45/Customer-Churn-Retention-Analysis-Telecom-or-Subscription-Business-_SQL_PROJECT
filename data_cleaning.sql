--  أول حاجة ننضف البيانات علشان نشتغل صح

--  نحذف أي مسافات زيادة ونوحد الحروف
UPDATE telecom_customers
SET gender = INITCAP(TRIM(gender)),
    Partner = INITCAP(TRIM(Partner)),
    Dependents = INITCAP(TRIM(Dependents)),
    Contract = INITCAP(TRIM(Contract)),
    Churn = INITCAP(TRIM(Churn));

--نحول الـ TotalCharges لأرقام (لو فيها Null أو نصوص)
UPDATE telecom_customers
SET TotalCharges = NULL
WHERE TotalCharges = '' OR TotalCharges IS NULL;

--ممكن نبدل القيم الغلط مثلا "No internet service" بـ "No"
UPDATE telecom_customers
SET OnlineSecurity = REPLACE(OnlineSecurity, 'No internet service', 'No'),
    OnlineBackup = REPLACE(OnlineBackup, 'No internet service', 'No'),
    DeviceProtection = REPLACE(DeviceProtection, 'No internet service', 'No'),
    TechSupport = REPLACE(TechSupport, 'No internet service', 'No'),
    StreamingTV = REPLACE(StreamingTV, 'No internet service', 'No'),
    StreamingMovies = REPLACE(StreamingMovies, 'No internet service', 'No');

-- حذف أي صف مكرر
DELETE FROM telecom_customers
WHERE ctid NOT IN (
  SELECT MIN(ctid)
  FROM telecom_customers
  GROUP BY customerID
);
