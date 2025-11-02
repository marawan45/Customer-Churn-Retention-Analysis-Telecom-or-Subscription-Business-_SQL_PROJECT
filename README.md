# 🧾 Customer Churn & Retention Analysis (SQL Project)
## 🎯 هدف المشروع | Project Objective

الهدف من المشروع ده إننا نفهم ليه بعض العملاء بيتركوا الخدمة (Churn) وازاي نقدر نحافظ على العملاء الحاليين (Retention).
التحليل معمول على بيانات شركة اتصالات، باستخدام SQL فقط من أول تنظيف البيانات لحد التحليل المتقدم.

The main goal is to analyze why customers leave and identify patterns that help improve retention strategies using pure SQL.

## 🧱 هيكل البيانات | Dataset Structure

البيانات فيها الأعمدة التالية:

Column	Description
customerID	رقم العميل الفريد
gender	نوع العميل (ذكر / أنثى)
SeniorCitizen	هل العميل كبير سن؟
Partner / Dependents	هل عنده شريك أو معالين؟
tenure	مدة الاشتراك بالشهور
PhoneService / InternetService	نوع الخدمة اللي بيستخدمها
OnlineSecurity / Backup / TechSupport	خدمات إضافية
Contract	نوع العقد (شهري – سنوي – سنتين)
PaymentMethod	طريقة الدفع
MonthlyCharges / TotalCharges	المدفوعات الشهرية والإجمالية
Churn	هل العميل ترك الخدمة؟ (Yes / No)
## 🧹 المرحلة الأولى: تنظيف البيانات | Data Cleaning

في المرحلة دي اشتغلنا على:

حذف المسافات الزايدة وتوحيد القيم (مثلاً: "no internet service" → "no")

تحويل الأعمدة النصية لأرقام عند اللزوم

حذف الصفوف المكررة بناءً على customerID

التعامل مع القيم المفقودة في TotalCharges

## 🔧 SQL Script: data_cleaning.sql

🔍 المرحلة التانية: التحليل الاستكشافي | Exploratory Data Analysis

في المرحلة دي بدأنا نفهم شكل البيانات والعلاقات الأساسية بين المتغيرات:

🔸 نسبة العملاء اللي تركوا الخدمة: ~26%

🔸 الـ Churn أعلى عند العملاء اللي عندهم عقود شهرية.

🔸 العقود السنوية والممتدة بتقلل احتمالية الترك.

🔸 العملاء اللي بيدفعوا أكتر شهريًا بيميلوا يتركوا أسرع.

## 📜 SQL Script: data_exploration.sql

📊 المرحلة التالتة: التحليل المتقدم | Advanced Analysis

هنا استخدمنا SQL Queries أعمق علشان نكتشف أنماط سلوكية:

💰 علاقة الـ MonthlyCharges بالـ Churn Rate

العملاء اللي بيدفعوا فوق 70$ شهريًا عندهم أعلى معدل Churn (~42%)

🔌 تأثير نوع الإنترنت

عملاء Fiber Optic بيتركوا أكتر من عملاء DSL (~30% vs 15%)

🧠 تحديد الـ High-Risk Segments

عملاء العقود الشهرية + الدفع الإلكتروني + Paperless Billing
هم أكتر فئة معرضة للترك.

## 📜 SQL Script: advanced_analysis.sql

📈 المرحلة الرابعة: تصور البيانات | Dashboard Ideas

تقدر تعمل Dashboard في Power BI أو Tableau بالشكل ده:

1️⃣ Overview Page

Total Customers

Overall Churn Rate

Avg Tenure & Monthly Charges

2️⃣ Customer Demographics

Churn Rate by Gender, Age, Partner, Dependents

3️⃣ Contract & Payment Analysis

Churn Rate by Contract Type

Churn Rate by Payment Method

4️⃣ High-Risk Segments

Top churn-prone groups

Retention recommendations

💡 أهم الاستنتاجات | Key Insights
التحليل	النتيجة
نوع العقد	العقود الطويلة تقلل الـ Churn
الفواتير العالية	العملاء اللي بيدفعوا أكتر بيمشوا أسرع
الدعم الفني	العملاء اللي عندهم TechSupport بيستمروا أكتر
الإنترنت	Fiber users أكثر عرضة للترك
🧠 اقتراحات لتحسين الاحتفاظ بالعملاء | Retention Strategies

تقديم خصومات على العقود السنوية.

تعزيز خدمة الدعم الفني والتواصل.

إنشاء نظام مكافآت للعملاء طويلين المدة.

مراقبة العملاء ذوي الفواتير العالية مبكرًا قبل تركهم.

🧰 الأدوات المستخدمة | Tools Used

🗄️ SQL (PostgreSQL / MySQL)

🧮 Excel / Power BI (للتصور)

📊 Data Cleaning & Exploratory Queries

## 📁 ملفات المشروع | Project Files
File	Description
schema.sql	إنشاء الجدول
data_cleaning.sql	تنظيف البيانات
data_exploration.sql	تحليل استكشافي
advanced_analysis.sql	تحليل متقدم
README.md	شرح المشروع الكامل
## 🌐 Author

👤 Marwan Eslam
💼 Data Analyst | SQL • Python • Power BI