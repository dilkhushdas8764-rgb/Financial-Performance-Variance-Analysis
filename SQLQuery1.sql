SELECT * FROM financial_performance ;

--Monthly variance report
SELECT
    Month,
    Department,
    Budget,
    Actual,
    (Actual - Budget) AS Variance,
    ROUND(((Actual - Budget) / Budget) * 100, 2) AS Variance_Percent
FROM financial_performance
ORDER BY Month, Department;

--Department-wise financial summary

SELECT
    Department,
    SUM(Budget) AS Total_Budget,
    SUM(Actual) AS Total_Actual,
    SUM(Revenue) AS Total_Revenue,
    SUM(Expense) AS Total_Expense,
    ROUND(SUM(Revenue - Expense), 2) AS Profit,
    ROUND((SUM(Actual) - SUM(Budget)) / SUM(Budget) * 100, 2) AS Overall_Variance_Percent
FROM financial_performance
GROUP BY Department
ORDER BY Profit DESC;

--Identify departments exceeding budget
SELECT
    Department,
    SUM(Actual) AS Actual_Spend,
    SUM(Budget) AS Planned_Budget,
    ROUND(((SUM(Actual) - SUM(Budget)) * 100.0 / SUM(Budget)), 2) AS Overspend_Percent
FROM financial_performance
GROUP BY Department
HAVING ((SUM(Actual) - SUM(Budget)) * 100.0 / SUM(Budget)) > 0
ORDER BY Overspend_Percent DESC;

--Rank Departments by Profit
SELECT
    Department,
    ROUND(SUM(Revenue - Expense), 2) AS Profit,
    RANK() OVER (ORDER BY SUM(Revenue - Expense) DESC) AS Profit_Rank
FROM financial_performance
GROUP BY Department;
