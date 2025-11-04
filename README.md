# Financial-Performance-Variance-Analysis

Financial Performance & Variance Analysis Dashboard | Excel, Power BI, SQL
– Designed a financial reporting dashboard tracking monthly revenue, expenses, and variance vs. budget across departments.
– Automated SQL-based data refresh and Power BI variance measures, improving reporting efficiency by 30%.
– Discovered 12% budget overspend in HR, enabling management cost control measures.

SQL Stage:

Import dataset into SQL (MySQL/MS SQL).

Write queries for:

Total revenue & expense per month

Budget vs. actual variance

Departmental performance ranking

Excel Stage:

Create pivot tables for monthly variance and cumulative totals.

Add formulas:

Variance = Actual - Budget

Variance % = (Actual - Budget)/Budget * 100

Power BI Stage:

Create visuals:

Clustered column chart for Revenue vs. Expense

Line chart for Variance %

Slicer for Department & Month

Add DAX:

Variance% = DIVIDE(SUM(Actual) - SUM(Budget), SUM(Budget))

Insights:

Identified HR overspending of 12%.

Found Marketing department underutilizing 8% of its budget.
