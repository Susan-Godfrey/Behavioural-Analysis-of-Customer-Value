# Understanding Customer Value: Behavioural Analysis of Profitability, Purchasing Patterns and Retention
## Introduction
Adventure Works, a prominent bicycle retailer, seeks to better understand its customer behaviour and profitability. By analyzing customer segments and purchasing patterns, the company can develop targeted marketing strategies and improve retention efforts.

## Problem Statement
Despite generating substantial revenue, Adventure Works faces challenges in customer retention and understanding which segments contribute most to profit, what are their puchasing pattern like and which are at risk of churn in order to gain clarity on customer engagement.

## Objectives
1. What customer segments are driving the most profit?
2. Who are our high-value customers?
3. What is the purchasing pattern?
4. Identify signs of disengagement and churn rate compared to retention.

## Tools & Methodology
### Tools Used:  
- SSMS(SQL Server Management Studio) was used for data querying and extaction from Adventure Works database containing over 70 tables.  
- Power BI was used to model tables/query views and develop the dashboard for management.  

### Methodology: 
Data cleaning was performed using SQL, where the following steps were executed:  
- **Extraction:** Data was extracted from database to create 5 views  
- **Cleaning:** Each view was cleaned by:
  - Removing duplicates and irrelevant entries.
  - Handling missing values using appropriate imputation techniques.
  - Standardising formats for some columns and other key variables.
- **Creation of Views:** Cleaned data was organised into views for easy access and analysis in Power BI.

Afterwards, the exported views were loaded into Power BI for data visualization.

## Data Modeling
The views which served as tables were modeled for proper customer analysis. This is seen below:
[ ]()
## Analysis
1. **What customer segments are driving the most profit?**  
[ ]()
The customer segment **Champions** ranks highest with an average CLV (Customer Lifetime Value) of $16.0K. While customers **At Risk** of churning is the second highest with an average CLV of $15.1K. Although the customer segment **Others** has generated the highest profit of $4.4M, its average CLV is relatively low ($2.22K). The high profit from **Others** could be as a result of higher number of customers categorized in that segment compared to other segments.    
Although **Champions** has the highest CLV in profit, more emphasis needs to be placed on **At Risk** segment which ranks second highest in both profit ($2.7M) and average CLV($15.1K).

2. **Who are our high-value customers?**
[ ]()
- 
