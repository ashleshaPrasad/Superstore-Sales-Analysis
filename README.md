# Superstore Sales Analysis

## Project Overview
This project analyzes Superstore sales data to understand overall sales performance, customer purchasing behavior, and product performance.
The analysis was performed using Excel, SQL, and Power BI to demonstrate an end-to-end data analysis workflow — from data exploration and business questions to SQL analysis and interactive dashboards.

## Business Objective
The objective of this analysis is to identify:
- Overall sales and order performance
- Sales trends over time
- Regional and category-level performance
- Customer purchasing behavior and sales concentration
- Product and sub-category performance
- Differences between sales volume and sales generated per order

## Tools & Technologies
- **Microsoft Excel** — Data exploration, pivot tables, calculations and initial analysis
- **MySQL** — Data querying and business analysis
- **Power BI** — Interactive dashboards and data visualization

## Dataset
The dataset contains Superstore transactional sales data, where each row represents a product line within an order.
Key fields include:
- Order ID
- Order Date
- Ship Date
- Customer ID
- Customer Name
- Segment
- Region
- Category
- Sub-Category
- Product Name
- Sales
  
## Business Questions

### Sales Analysis
- How much total sales were generated?
- How did sales change over time?
- Which years, months, regions, and categories generated the highest sales?
- Which states contributed the most to overall sales?

### Customer Analysis
- How many unique customers and orders are there?
- How frequently do customers purchase?
- What proportion of customers are repeat customers?
- Which customer segments generate the most sales?
- How concentrated is revenue among the highest-value customers?

### Product Analysis
- Which individual products generate the highest sales?
- Which sub-categories generate the most sales?
- Which sub-categories have high order volumes?
- Which sub-categories generate the highest sales per order?
- How much of total sales is contributed by the top 10 products?

## Analysis Workflow
The project followed a structured data analysis workflow:
1. **Business Understanding** — Defined the key business questions and KPIs.
2. **Data Understanding** — Examined the dataset structure, dimensions, measures, and transaction grain.
3. **Data Preparation** — Cleaned and prepared the data for analysis.
4. **Excel Analysis** — Performed exploratory analysis using formulas, pivot tables, and calculations.
5. **SQL Analysis** — Loaded the dataset into MySQL and used SQL queries to answer business questions.
6. **Power BI Visualization** — Built interactive dashboards for Sales, Customer, and Product analysis.
7. **Business Interpretation** — Consolidated the key findings and observations from the analysis.

## Sales Analysis
The sales analysis was performed to understand overall performance, sales trends, and the contribution of different regions and categories.

### Key Metrics
- **Total Sales:** $2.26M
- **Distinct Orders:** 4,922
- **Unique Customers:** 793
- **Average Order Value:** $459.48
- **Analysis Period:** January 2015 – December 2018

### Sales Performance by Year
Sales declined slightly in 2016 before increasing strongly in the following years:
- **2015:** $479.9K
- **2016:** $459.4K (-4.26%)
- **2017:** $600.2K (+30.64%)
- **2018:** $722.1K (+20.30%)

**Key observation:** 2018 recorded the highest annual sales at approximately $722K, following strong growth in 2017 and 2018.

### Regional Performance
The **West region** contributed approximately **31.4% of total sales**, making it the largest regional contributor.

### Category Performance
**Technology** generated approximately **36.6% of total sales**, making it the leading category by sales contribution.

### Time-Based Trends
- Q4 consistently recorded the strongest sales performance across the analysis period.
- November and December were among the strongest months in most years.
- January and February generally recorded lower sales.
- 2018 was the strongest year in the dataset.

## Customer Analysis
The customer analysis focused on understanding purchasing frequency, customer segments, and revenue concentration.

### Customer Metrics
- **Unique Customers:** 793
- **Average Orders per Customer:** 6.21
- **Average Order Value:** $459.48
- **Repeat Customers:** 98.36%
- **One-Time Customers:** 1.64%

### Customer Segment Performance
The **Consumer segment** generated the highest sales and also had the largest customer base and order volume.
- **Consumer:** $1.15M sales
- **Corporate:** $688.5K sales
- **Home Office:** $425.0K sales

### Customer Purchasing Behavior
Customer purchasing was concentrated around **4–7 orders per customer**, with **5 orders being the most common frequency**, representing 136 customers.

### Revenue Concentration
The top **20% of customers contributed 48.48% of total sales**, indicating that a significant portion of revenue comes from the highest-value customer group.

### Highest-Selling Customer
**Sean Miller** was the highest-selling individual customer, generating approximately **$25.04K** in sales.

## Product Analysis
The product analysis focused on identifying the products and sub-categories that contribute most to sales, as well as comparing order volume with sales generated per order.

### Product Performance
- **Top-Selling Product:** Canon imageCLASS 2200 Advanced Copier — $61.60K
- **Top 10 Products' Sales Contribution:** 10.82% of total sales

### Sub-Category Performance
**Phones** and **Chairs** generated the highest total sales among the sub-categories.
- **Phones:** $327.8K
- **Chairs:** $322.8K
- **Storage:** $219.3K
- **Tables:** $202.8K

### Sales per Order
The analysis also compared sales generated per distinct order across sub-categories.
**Copiers** and **Machines** generated substantially higher sales per order despite having relatively low order volumes, while categories such as **Paper** and **Fasteners** had much lower sales per order.

This comparison helped distinguish between products that generate sales through **high order frequency** and those that generate sales through **higher-value orders**.

## Key Business Insights

- Sales performance strengthened significantly after 2016, with 2018 recording the highest annual sales at approximately $722K.
- Q4 consistently showed stronger sales performance, while January and February generally recorded lower sales.
- The West region contributed approximately 31.4% of total sales.
- Technology was the largest category by sales contribution at approximately 36.6%.
- Consumer customers generated the highest sales, order volume, and customer count among the three segments.
- Customer purchasing was concentrated around 4–7 orders, with 5 orders being the most common frequency.
- 98.36% of customers were repeat customers, while 1.64% were one-time customers.
- The top 20% of customers contributed 48.48% of total sales.
- Phones and Chairs were the highest-selling sub-categories.
- Copiers and Machines generated high sales per order despite relatively low order volumes.
- The top 10 products contributed 10.82% of total sales.

## Recommendations

Based on the analysis, the following areas could be considered:
- **Customer Retention:** Focus on retaining high-value customers because the top 20% of customers contribute 48.48% of total sales.
- **Seasonal Planning:** Use the stronger Q4 sales pattern to support inventory and sales planning during peak periods.
- **Category Strategy:** Monitor Technology performance and evaluate opportunities to maintain its contribution to overall sales.
- **Product Strategy:** Further evaluate high sales-per-order sub-categories such as Copiers and Machines alongside their relatively lower order volumes.
- **Customer Segmentation:** Use segment-level performance to support more targeted customer engagement and sales strategies.

## Dashboard Preview

### Sales Performance Analysis

![Sales Dashboard](Screenshots/sales_analysis.png)

### Customer Analysis

![Customer Dashboard](Screenshots/customer_analysis.png)

### Product Performance Analysis

![Product Dashboard](Screenshots/product_analysis.png)