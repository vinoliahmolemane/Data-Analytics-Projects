
# Advanced Business Intelligence Dashboard in Excel

A capstone project that turns raw sales, customer, finance and operations data into clean, usable information and an interactive dashboard, all built in Microsoft Excel.

## Business question

Is the business making money, who are its key customers, and where are the problems in sales, delivery and returns?

## Dataset

The workbook combines five sources:

| Sheet | Contents |
|---|---|
| `Sales_All` | 90 orders across three quarters (order ID, date, region, customer, product, quantity, unit price) |
| `Product_List` | 6 products with category, unit price, unit cost and discount |
| `Customer_List` | 28 customers with names, emails and region |
| `Finance_Data` | Monthly overheads, salaries and other expenses (January to September 2025) |
| `Operations_Data` | Delivery days and return rate for each order |

The data is sample data provided for training.

## What I built

**Data preparation**
- Combined the quarterly sales into one sheet, removed duplicate orders and set dates to `DD/MM/YYYY`
- Standardised customer names with `PROPER()` and extracted email domains with `RIGHT` and `FIND`
- Flagged duplicate customers using conditional formatting
- Added product, finance and operations details to every order using `XLOOKUP`

**Calculations**
- Calculated revenue, discounted revenue, allocated overhead and profit for each order
- Classified customers as VIP, Regular or Low Value using `IFS`
- Used `INDEX`/`MATCH` lookups and a dynamic named range created with `OFFSET`
- Used dynamic arrays (`UNIQUE`, `COUNTIF`, `AVERAGEIF`) and `TEXTJOIN` to list the products each customer bought

**Data management**
- Added data validation drop-down lists for region and product category

**Analysis and visuals**
- Built PivotTables for revenue and profit by region, profit by category, customer classification, average delivery days and top 5 products
- Added region and category slicers and a date timeline
- Created a combo chart (revenue and profit margin), a Pareto chart (80/20 rule for products) and an expenses chart
- Built a dashboard with four key figures: total revenue, total profit, top customer and on-time delivery %

## Key results

| Metric | Value |
|---|---|
| Total revenue | R441,262 |
| Total profit | -R12,027 |
| Top customer | Customer 1017 (R38,912) |
| On-time delivery | About 59% (5 days or fewer) |

## Insights

- **The business made a loss.** Overheads (R307,026) account for about 70% of revenue.
- **Some products sell below cost.** Headphones (price R106, cost R323) and Monitors (price R396, cost R463) lose money on every sale. These figures should be checked against the source data.
- **No customer qualifies as VIP.** The highest-spending customer spent R38,912, which is below the R50,000 threshold.
- **Delivery needs improvement.** Only about 59% of orders arrive within 5 days.

## Tools and skills

Excel, PivotTables, slicers and timelines, conditional formatting, data validation, XLOOKUP, INDEX/MATCH, IFS, dynamic arrays, named ranges, charts and dashboard design.

## Known limitations

- This version does not include a Return Rate % calculated field, a map chart, or the optional macro and what-if extras.
- The workbook is available on request.

## Author

**Vinoliah Molemane**
Business Intelligence and Strategic Business Analysis | South Africa

[LinkedIn](https://www.linkedin.com/in/masi-vinoliah-molemane-b14541243/) | [GitHub](https://github.com/vinoliahmolemane)
