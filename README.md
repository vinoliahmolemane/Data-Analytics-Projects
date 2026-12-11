# Sales Dashboard in Excel

A project where I took messy sales data and turned it into a clear Excel dashboard. It shows how much the business sells, how much profit it makes, who the best customers are, and how well deliveries are going.

## What this project answers

- Is the business making money?
- Who are the best customers?
- Where are the problems with sales, delivery and returns?

## The data

I used five sets of data:

| Sheet | What it has |
|---|---|
| `Sales_All` | 90 orders (date, region, customer, product, quantity, price) |
| `Product_List` | 6 products with their category, price, cost and discount |
| `Customer_List` | 28 customers with names, emails and region |
| `Finance_Data` | Monthly overheads, salaries and other expenses |
| `Operations_Data` | Delivery days and return rate for each order |

This is practice data from my training course.

## What I did

**1. Cleaned the data**
- Put all sales into one sheet and removed repeated orders
- Made all dates look like DD/MM/YYYY
- Fixed customer names so they all look the same
- Pulled the email domain out of each email address
- Highlighted repeated customers
- Joined product, finance and delivery details to each order

**2. Did the calculations**
- Worked out revenue, discounted revenue and profit for each order
- Shared the monthly overheads across the orders
- Sorted customers into VIP, Regular and Low Value
- Used lookup formulas to find product details
- Made a list of products each customer bought

**3. Made it easy to use**
- Added drop-down lists for region and product category

**4. Analysed and showed the results**
- Built PivotTables for revenue, profit, customer types, delivery time and top 5 products
- Added slicers and a timeline to filter by region, category and date
- Made charts, including a Pareto chart (the 80/20 rule)
- Built a dashboard with four main numbers: total revenue, total profit, top customer and on-time delivery

## Main results

| What | Result |
|---|---|
| Total revenue | R441,262 |
| Total profit | -R12,027 |
| Top customer | Customer 1017 (R38,912) |
| On-time delivery | About 59% (5 days or less) |

## What I found

- **The business made a loss.** Overheads were R307,026, which is about 70% of revenue.
- **Some products lose money.** Headphones cost R323 but sell for R106. Monitors cost R463 but sell for R396.
- **There are no VIP customers.** The biggest customer spent R38,912, which is less than the R50,000 needed.
- **Deliveries are slow.** Only about 59% of orders arrive within 5 days.

## Skills I used

Excel, PivotTables, slicers, conditional formatting, data validation, XLOOKUP, INDEX/MATCH, IFS, charts and dashboard design.

## What is not finished

- A return rate calculation in the PivotTable
- A map chart
- Macros and what-if analysis (these were optional)

The Excel file is available if you ask me.

## About me

**Vinoliah Molemane**
Business Intelligence and Strategic Business Analysis | South Africa

[LinkedIn](https://www.linkedin.com/in/masi-vinoliah-molemane-b14541243/) | [GitHub](https://github.com/vinoliahmolemane)
