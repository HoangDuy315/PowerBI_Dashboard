select * from [HR-Employee-Attrition]

-- Total Employee - 1470
select count(EmployeeCount) as total_Employee from [HR-Employee-Attrition]

-- Average Age - 36
select AVG(Age) as Avg_Age from [HR-Employee-Attrition]

-- Average Monthly Income - 6502
select Avg(MonthlyIncome) as Avg_Monthly_Income from [HR-Employee-Attrition]

-- Average worklifebalance - 2
select AVG(WorkLifeBalance) as Avg_WorklifeBalance from [HR-Employee-Attrition]

-- Average Working Hours - 65
select AVG(HourlyRate) as Avg_WorkingHours from [HR-Employee-Attrition]

-- Attrition rate - 16,12
SELECT 
    CAST(SUM(Attrition) AS FLOAT) / COUNT(*) * 100 AS AttritionRate
FROM [HR-Employee-Attrition];

-- Overtime percentage - 28,29
SELECT 
    CAST(SUM(OverTime) AS FLOAT) / COUNT(*) * 100 AS OverTimeRate
FROM [HR-Employee-Attrition];

-- Average Environment Satisfication - 2
select avg(EnvironmentSatisfaction) as Avg_Env_Sastification from [HR-Employee-Attrition]

-- Average Job Satisfication - 2
select AVG(JobSatisfaction) as Avg_Job_Sastification from [HR-Employee-Attrition]
