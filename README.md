# Retail Sales Analysis

## Project Overview

This project explores a retail sales dataset using MySQL to understand business performance, customer purchasing behaviour, product performance and sales trends.

The analysis focuses on extracting meaningful insights from transactional data and using SQL to answer practical business questions.

## Business Objective

**How is this retail business performing, and what does its sales data reveal about its products, customers and sales trends?**

The analysis explores four key areas:

- Overall sales performance
- Product performance
- Customer demographics
- Monthly sales trends

## Tools Used

- MySQL
- MySQL Workbench
- GitHub

## Dataset

The analysis uses the [Retail Sales Dataset on Kaggle](https://www.kaggle.com/datasets/mohammadtalib786/retail-sales-dataset).

The dataset contains 1,000 transactions involving three product categories: Electronics, Clothing and Beauty.

## Analysis

The SQL analysis is organised into the following sections:

| File | Analysis |
|---|---|
| [01_data_exploration.sql](sql/01_data_exploration.sql) | Data exploration and quality checks |
| [02_product_analysis.sql](sql/02_product_analysis.sql) | Revenue, quantity sold and average revenue per unit |
| [03_demographic_analysis.sql](sql/03_demographic_analysis.sql) | Revenue and purchasing patterns across age groups |
| [04_monthly_sales_trends.sql](sql/04_monthly_sales_trends.sql) | Monthly performance, MoM and YoY comparisons |
| [05_ranking_analysis.sql](sql/05_ranking_analysis.sql) | Ranking product categories and customers |

## Key Findings

- **Electronics** generated the highest total revenue at 156,905.
- **Clothing** recorded the highest quantity sold at 894 units.
- Customers aged 46–55 (GROUP_4) generated the highest total revenue among the age groups.
- Customers aged 18–25 (GROUP_1) recorded the highest average transaction value.
- May 2023 recorded the highest monthly revenue and quantity sold.
- September 2023 recorded the lowest monthly revenue within 2023.

## Limitations

- Each customer appears only once in the dataset, limiting repeat purchase and customer retention analysis.
- Product costs are unavailable, so profitability cannot be determined.
- January 2024 contains only four transactions, making year-over-year comparisons for that month unreliable.
- The dataset does not establish causation behind observed sales patterns.

## Project Insights

Detailed findings and interpretations are documented in [sales_insights.md](insights/sales_insights.md).


