# Retail Sales & Performance Analytics

## Project Overview

This project analyzes supermarket sales transactions to identify product-line performance, branch-level sales patterns, customer purchasing behavior, payment preferences, and sales trends.

The goal is to transform raw transaction data into actionable business insights using Python, MySQL, and Power BI.

## Business Objectives

- Evaluate overall sales performance.
- Identify the highest- and lowest-performing product lines.
- Compare sales across branches and cities.
- Analyze member and normal customer purchasing behavior.
- Examine payment method preferences.
- Explore sales patterns by weekday and hour.
- Present findings through an interactive Power BI dashboard.

## Tools and Technologies

- **Python:** Data cleaning, exploratory data analysis, and visualization.
- **Pandas and NumPy:** Data manipulation and analysis.
- **Matplotlib and Seaborn:** Data visualization.
- **MySQL:** SQL queries for business analysis.
- **Power BI:** Interactive dashboard and business insights.
- **Jupyter Notebook:** Python analysis environment.
- **GitHub:** Project versioning and portfolio presentation.

## Dataset

The dataset contains 1,000 supermarket transactions from January 1 to March 30, 2019.

It includes transaction dates and times, branches, cities, customer types, gender, product lines, unit prices, quantities, sales, payment methods, ratings, and financial fields.

## Project Workflow

1. **Data preparation:** Loaded the raw CSV into Python, checked missing values and duplicates, converted date and time fields, and created analytical columns.
2. **Exploratory analysis:** Examined sales by product line, branch, customer type, payment method, weekday, and hour.
3. **SQL analysis:** Used MySQL to calculate overall KPIs and compare product-line, branch, customer, and payment performance.
4. **Dashboard development:** Built a Power BI report with KPI cards, comparison charts, sales trends, and filters.
5. **Business insights:** Summarized the key findings and recommendations on a dedicated report page.

## Key Findings

- **Total sales:** 322,966.75 across 1,000 transactions.
- **Units sold:** 5,510.
- **Top product line:** Food and beverages, with sales of 56,144.84.
- **Top-performing city:** Naypyitaw, with sales of 110,568.71.
- **Customer type:** Members contributed 58.74% of total sales.
- **Highest-sales weekday:** Saturday, with sales of 56,120.81.
- **Average customer rating:** 6.97 out of 10.

## Dashboard

The Power BI report includes an overview of sales performance and a dedicated Business Insights page.

Dashboard screenshots are available in the `05_Images` folder.

## Business Recommendations

- Investigate the products driving strong Food and beverages sales.
- Study Naypyitaw's sales patterns to identify practices worth testing in other branches.
- Evaluate loyalty-program engagement and test member offers.
- Maintain convenient payment options across cash, e-wallet, and credit card.
- Use weekday and hourly sales patterns to inform staffing and promotional experiments.

## Project Structure

```text
Retail Sales & Performance Analytics/
├── 01_Dataset/
├── 02_Python/
├── 03_SQL/
├── 04_PowerBI/
├── 05_Images/
└── README.md
```

## Data Quality Note

The dataset's `gross income` field matches its recorded `Tax 5%` field. Therefore, this project does not interpret that field as net profit.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from preparing raw transaction data to querying business metrics and communicating findings through a Power BI dashboard.