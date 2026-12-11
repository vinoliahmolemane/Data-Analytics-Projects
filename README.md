# Advanced Business Intelligence Dashboard in Excel

A capstone project that turns raw sales, customer, finance and operations data into a cleaned dataset, calculated metrics, PivotTables and an interactive dashboard, all built in Microsoft Excel.

## Business question

Is the business making money, who are the key customers, and where are the problems in sales, delivery and returns?

## Dataset

The workbook combines five sources:

| Sheet | Contents |
|---|---|
| `Sales_All` | 90 orders across three quarters (OrderID, date, region, customer, product, quantity, unit price) |
| `Product_List` | 6 products with category, unit price, unit cost and discount |
| `Customer_List` | 28 customers with names, emails and region |
| `Finance_Data` | Monthly overheads, salaries and other expenses (Jan to Sep 2025) |
| `Operations_Data` | Delivery days and return rate per order |

The data is sample data supplied for training.

## What I built

**Data preparation**
- Combined quarterly sales into one sheet with no duplicate orders and dates in `DD/MM/YYYY` format
- Cleaned customer names with `PROPER()` and extracted email domains with `RIGHT` and `FIND`
- Flagged duplicate customers with conditional formatting
- Joined product, finance and operations data to every order using `XLOOKUP`

**Calculations**
- Revenue, Discounted Revenue, Allocated Overhead and Profit per order
- Customer classification (VIP, Regular, Low Value) using `IFS`
- `INDEX`/`MATCH` lookups and a dynamic named range using `OFFSET`
- Dynamic arrays: `UNIQUE`, `COUNTIF`, `AVERAGEIF`, and `TEXTJOIN` to list each customer's products

**Data management**
- Data validation drop-downs for region and product category

**Analysis and visuals**
- PivotTables for revenue and profit by region, profit by category, customer classification, average delivery days and top 5 products
- Region and category slicers and a date timeline
- Combo chart (revenue and profit margin), Pareto chart (80/20 rule for products) and an expenses chart
- Dashboard with four KPIs: total revenue, total profit, top customer and on-time delivery %

## Key results

| Metric | Value |
|---|---|
| Total revenue | R441,262 |
| Total profit | -R12,027 |
| Top customer | Customer 1017 (R38,912) |
| On-time delivery | about 59% (5 days or fewer) |

## Insights

- **Profit is negative.** Overheads (R307,026) take up about 70% of revenue.
- **Some products lose money on every sale.** Headphones (price R106, cost R323) and Monitors (price R396, cost R463) are priced below cost. This should be checked against the source data.
- **No customer qualifies as VIP.** The highest customer revenue is R38,912, below the R50,000 threshold.
- **Delivery is the weak spot.** Only about 59% of orders arrive within 5 days.

## Tools and skills

Excel, PivotTables, slicers and timelines, conditional formatting, data validation, XLOOKUP, INDEX/MATCH, IFS, dynamic arrays, named ranges, charts and dashboard design.

## Known limitations

- The Return Rate % calculated field, a map chart and the macro and what-if extras are not included in this version.
- The workbook is available on request.

## Author

**Masi Vinoliah Molemane**
Business Intelligence and Strategic Business Analysis | South Africa

[LinkedIn](https://www.linkedin.com/in/masi-vinoliah-molemane-b14541243/) | [GitHub](https://github.com/vinoliahmolemane)
