
# Sales Operations and Supplier Planning: SQL and Power BI Project

A data analytics project that compares actual sales with the sales plan. It uses SQL Server for the sales data and Power BI for a three-page report. The report shows which products and suppliers need attention.

## Business scenario

A sales team manages six stock items from six suppliers. Management wants to:

- compare actual sales and profit with the plan
- find suppliers who deliver slower than the target
- decide which products need action

The plan covers January to December 2015. Sales history covers 2013 to 2015.

## Data sources

| Source | What it has | How I used it |
|---|---|---|
| Wide World Importers (SQL Server) | Invoices, products, suppliers and customers | Actual sales, units sold and profit |
| Monthly Stock Plan (CSV) | 72 monthly plan rows with target sales, lead time, priority and status | Main planning table |
| Supplier Service Plan (CSV) | 6 suppliers with target lead times, risk level and action owner | Supplier details added to the plan |

Wide World Importers is a free sample database from Microsoft. The planning files are training data.

## What I did

**1. Prepared the data (SQL)**
- Restored the Wide World Importers database
- Kept only 2013 to 2015 sales and the six stock items in the plan
- Joined invoices to invoice lines, and stock items to suppliers
- Combined the stock plan and supplier plan using `SupplierID`. All 72 rows matched.
- Added two new columns to the planning table `FactStockActionPlan`:
  - `LeadTimeGapDays`: actual lead time minus target lead time
  - `ActionRequired`: shows "Review required" when the risk is High or the lead time is above target. Otherwise it shows "Monitor".

**2. Built the data model (Power BI)**
- Two main tables: actual sales and the stock plan
- Three supporting tables: products, customers and dates
- Simple one-to-many links between the tables

**3. Created measures (DAX)**
- Total Sales, Total Gross Profit and Gross Profit Margin %
- Total Target Sales and Sales Variance to Plan
- Average Lead-Time Gap, Action Rows and Critical Plan Rows

**4. Built the report (3 pages)**

| Page | What it shows |
|---|---|
| 1. Overview | 2015 actual sales against plan, profit margin and products that need action |
| 2. Product and supplier risk | Lead times, risk levels, priorities and who owns each action |
| 3. Sales performance | Sales, units and profit by product and supplier from 2013 to 2015 |

## Questions the report answers

- How did sales and profit change from 2013 to 2015?
- Which products are above or below the monthly target?
- Which products have the biggest sales targets?
- Which suppliers are slower than their target?
- Which items need review, and who is responsible?
- How do the monthly targets change during 2015?

## Skills used

- Writing SQL queries with filters and joins
- Cleaning data and checking data types
- Combining tables and adding calculated columns
- Checking data quality (for example, all 72 rows matched)
- Building a data model
- Writing DAX measures
- Creating interactive dashboards with filters
- Comparing actual results with a plan

## Tools

SQL Server, SQL Server Management Studio, Power BI Desktop, Power Query and DAX.

## Notes

- The report uses a copy of the database on my own computer, so its data connection will not refresh on another computer.
- Wide World Importers can be downloaded for free from Microsoft.

## Author

**Vinoliah Molemane**
Business Intelligence and Strategic Business Analysis | South Africa

[LinkedIn](https://www.linkedin.com/in/masi-vinoliah-molemane-b14541243/) | [GitHub](https://github.com/vinoliahmolemane)
