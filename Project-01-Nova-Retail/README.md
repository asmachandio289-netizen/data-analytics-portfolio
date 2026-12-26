# Project 01 — Nova Retail: Retail Sales Analysis

## Project Overview

Nova Retail is an end-to-end data analytics project combining Microsoft Excel and PostgreSQL to analyse a synthetic retail sales dataset containing 500 unique order records.

The project demonstrates the data analytics workflow, from data cleaning and exploration to SQL analysis, interactive dashboard development, and business recommendations.

## Tools & Technologies

- Microsoft Excel
- PostgreSQL
- SQL
- Pivot Tables & Pivot Charts
- Excel Slicers
- DB Fiddle

## Dataset

- 500 unique order records
- 14 columns
- 170 unique customers
- 8 cities
- 3 product categories
- 3 order statuses

## Part 1 — Excel Analysis

### Work Performed
- Identified and removed 3 duplicate records.
- Investigated 7 missing cells.
- Standardised inconsistent city names.
- Performed sales analysis using Pivot Tables.
- Created charts and an interactive dashboard.
- Added slicers for Category, Region, and Customer Segment.

### Excel Dashboard

The interactive dashboard presents:
- Total recorded sales
- Order performance
- Category-wise sales
- Regional sales
- Customer segment analysis

### Excel Case Study

The Excel analysis identified Electronics as the highest-performing product category, while the Central region generated the highest recorded sales.

## Part 2 — SQL Analysis

### Database Development
Created a PostgreSQL database containing all 500 retail order records.

### SQL Techniques
- SELECT and FROM
- COUNT(), SUM(), AVG()
- GROUP BY and ORDER BY
- LIMIT
- DATE_TRUNC()
- CASE WHEN
- Conditional aggregation
- NULL handling
- Data quality checks

### SQL Analysis Performed
- Category-wise sales analysis
- Regional sales performance
- Customer segment analysis
- Order status analysis
- Monthly sales trends
- Top-selling products
- Payment method analysis
- City-wise sales performance
- Category and order status comparison
- Overall business performance

### SQL Case Study

The SQL analysis found that:
- Electronics generated PKR 9,746,050 in recorded sales.
- Central region generated PKR 7,620,175.
- Small Business customers had the highest average order value.
- Monitors generated the highest product sales.
- October recorded the highest monthly sales.

**Live SQL Project:** [Explore Nova Retail on DB Fiddle](https://www.db-fiddle.com/f/aPn8yK9CUUxxNMyQLe2nG/1)

## Overall Business Insights

| Metric | Result |
|---|---:|
| Total Orders | 500 |
| Recorded Sales | PKR 17,938,242.50 |
| Average Order Value | PKR 35,876.49 |
| Unique Customers | 170 |
| Completed Orders | 308 |
| Returned Orders | 94 |
| Cancelled Orders | 98 |

## Business Recommendations

1. Investigate opportunities to grow Electronics sales.
2. Study the Central region's successful sales performance.
3. Develop targeted engagement strategies for Small Business customers.
4. Investigate returned and cancelled orders.
5. Review demand and inventory for top-selling products.

## Data Limitations

- Dataset is synthetic and created for analytical practice.
- Recorded sales include completed, returned, and cancelled orders.
- Recorded sales should not be interpreted as net revenue.
- The dataset covers January–November 2026.
- Product costs are unavailable, so profitability cannot be calculated.

## Project Deliverables

- Excel workbook and cleaned dataset
- Interactive Excel dashboard
- Excel case study
- PostgreSQL database script
- SQL analysis queries
- SQL query results
- SQL case study
- Business insights and recommendations

## Conclusion

This project demonstrates the practical application of Excel and SQL in retail data analytics. It combines data preparation, analytical querying, visualisation, and business interpretation in one complete portfolio project.

**Project Status: Completed**
