# Understanding Customer Value: Behavioural Analysis of Profitability, Purchasing Patterns and Retention
### Table Of Contents
- [Introdudction](#introduction)
- [Data Source](#data-source)
- [Problem Statement](#problem-statement)
- [Objectives](#objectives)
- [Tools & Methodology](#tools--methodology)
- [Data Overview](#data-overview)
- [Analysis](#analysis)
- [Recommendations](#recommendations)
- [Limitations](#limitations)
- [Conclusion](#conclusion)
- [Dashboard](#dashboard)

## Introduction
Adventure Works, a prominent bicycle retailer, seeks to better understand its customer behaviour and profitability. By analyzing customer segments and purchasing patterns, the company can develop targeted marketing strategies and improve retention efforts.

## Data Source
The dataset was extracted from [Microsoft Learn](https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure?view=sql-server-ver17&tabs=ssms) as a database bak file. 

## Problem Statement
Despite generating substantial revenue, Adventure Works lacks sufficient insight into its customer base to understand which customer segments drive the most profit, how purchasing behaviours differ across segments, and which customers are at risk of churn. This limits its ability to evaluate customer value, identify retention risks, and make informed decisions to strengthen customer engagement and profitability.

## Objectives
1. What customer segments are driving the most profit?
2. Who are our high-value customers?
3. What is the purchasing pattern?
4. Identify signs of disengagement and churn rate compared to retention.

## Tools & Methodology
### Tools Used:  
- SSMS(SQL Server Management Studio) was used for data querying and extaction from Adventure Works database containing over 70 tables.  
- Power BI was used to model tables/views and develop the dashboard for management.  

### Methodology: 
Data cleaning was performed using SQL, where the following steps were executed:  
- **Extraction:** Data was extracted from database to create 5 views  
- **Cleaning:** Each view was cleaned by:
  - Removing duplicates and irrelevant entries.
  - Handling missing values using appropriate imputation techniques.
  - Standardising formats for some columns and other key variables.
- **Creation of Views:** The cleaned data was organized into views for easy access and analysis.  
Afterwards, the exported views were loaded into Power BI for data visualization.
```sql
--Extract necessary data from some tables to create the Customer view
CREATE VIEW vw_Customer AS
SELECT
	CustomerID,
	TerritoryID,
	CustomerName,
	EmailAddress,
	EmailPromotionStatus,
	CustomerType,
	PhoneNumber,
	City,
	StateProvince,
	CountryRegion
FROM(
	SELECT 
		c.CustomerID,
		c.TerritoryID,
		--p.FirstName,
		--p.LastName,
		--p.MiddleName,
		--s.Name AS StoreName,
		COALESCE(p.FirstName + ' ' + p.LastName, s.Name, 'Unknown') AS CustomerName,
		ISNULL(e.EmailAddress, 'Unknown') AS EmailAddress,
		p.EmailPromotion,
		CASE
			WHEN p.EmailPromotion = 0 THEN 'Do Not Send'
			WHEN p.EmailPromotion = 1 THEN 'Send Occasionally'
			WHEN p.EmailPromotion = 2 THEN 'Send Frequently'
			ELSE 'Unknown'
		END AS EmailPromotionStatus,
``` 
**Note:** You can check out the complete **Customer** view query [here](./All%20Views/view_Customer.sql) and the other views [here](./All%20Views/)

## Data Overview 
The analysis utilizes 5 Tables extracted as views from some tables in the Adventure works database.  
- **Order Detail:** Contains detailed transaction data.
- **Sales Territory:** Includes geographic data on sales territories.
- **Sales Person:** Provides information on sales representatives.
- **Customer:** Contains customer demographic and profile information.
- **Product:** Lists product details and categories.

### Data Modeling
The views which served as tables were modeled for proper customer analysis. This is seen below:
![Data Modeling](Visuals/Data_Modeling.png)

## Analysis
1. **What customer segments are driving the most profit?**  
![Total Profit by RFM Segment](Visuals/Total_Profit_by_RFM_Segment.png) ![Avg CLV Profit by RFM Segment](Visuals/Avg_CLV_Profit_by_RFM_Segment.png)  
The **Champions** segment has the highest average Customer Lifetime Value (CLV) at $16.0K, followed closely by the **At Risk** segment at $15.1K. Although, the **Others** segment contributes the highest total profit ($4.4M), its average CLV is relatively low at $2.22K. This could be attributed to the larger number of customers within this segment compared to the other segments.  
While **Champions** leads in average CLV, the **At Risk** segment deserves particular attention. It ranks second in both total profit ($2.7M) and average CLV ($15.1K), indicating that these customers represent significant value to the business but may be at risk of being lost. Prioritising targeted retention strategies for this segment could help protect their future contributions to profitability.  
**Potential Loyalist** with an average CLV of $10.3K is also a promising segment that fall into high-value customers. 

2. **Who are our high-value customers?**  
![Most Profitable Customers](Visuals/Most_Profitable_Customers.png)  
The top 5 customers generated relatively similar profits, with little variation among them. Marcia Sultan and Margaret Vanderkamp lead the group, each contributing $39K in profit, followed closely by Roger Harui and Richard Bready, who each generated $38K.

3. **What is the purchasing pattern?**  
![Purchasing Pattern](Visuals/Purchasing_Pattern.png)    
Although **Bikes** generates the highest revenue ($95M), it also leads in profitability, contributing $7.9M in profit and reinforcing its position as Adventure Works' strongest-performing product category. Within **Bikes**, Road, Mountain and Touring bikes are the primary profit drivers. Overall, Bikes accounts for 85% of total profit, while **Accessories**, **Components** and **Clothing** contribute the remaining 15%.   

4. **Identify signs of disengagement and churn rate compared to retention.**  
![Customer Cohort Breakdown](Visuals/Customer_Cohort_Breakdown.png)   
Although Adventure works experiences customer disengagement gradually as the months progresses, things took a different turn in 2013. From July 2013 to June 2014 (Q3 2013–Q2 2014), Adventure Works experienced a significant decline in customer retention. Monthly customer churn rate ranged from 76% to 99%, with over 1,000 customers disengaging in most months. Consequently, only 2% – 12% of customers were retained each month during this period.

**Note:** In the cohort analysis, churn refers to customers who made no purchases in the following month or any subsequent months.

## Recommendations 
1. **Prioritise Retention of High-Value Customers**  
**Action:** Develop targeted retention strategies for customers in the At Risk segment while maintaining loyalty among Champions and Potential Loyalists.  
**Strategy:** Use purchase history, spending patterns and last purchase dates to identify customers showing signs of disengagement. Reach out to At Risk customers with personalised offers and product recommendations to encourage repeat purchases. Reward Champions with exclusive benefits and early access to new products to maintain their loyalty.  
**Expected Impact:** Retain valuable customers, prevent further loss of revenue and encourage repeat purchases.

2. **Strengthen Customer Re-engagement Strategies**  
**Action:** Introduce a structured follow-up programme to address the significant decline in customer retention observed between Q3 2013 and Q2 2014.  
**Strategy:** Set up automated follow-up emails and personalised promotions for customers who have not made purchases within defined periods. Monitor their responses and purchasing activity to identify which engagement strategies are most effective.  
**Expected Impact:** Reconnect with inactive customers and encourage them to return and make further purchases.  

3. **Leverage the Profitability of the Bikes Category**  
**Action:** Sustain demand for the most profitable bike subcategories: Road, Mountain and Touring bikes.  
**Strategy:** Focus marketing efforts on these high-performing products and introduce product bundles that pair bikes with complementary accessories and components. Monitor product profitability to ensure promotional activities remain profitable.  
**Expected Impact:** Maintain strong profits from Bikes while creating more sales opportunities for complementary products.  

4. **Improve Profitability Across Other Product Categories**  
**Action:** Identify opportunities to increase the profit contribution of Accessories, Components and Clothing, which collectively account for only 15% of total profit.   
**Strategy:** Analyse sales volumes, profit margins and customer preferences to identify products with growth potential. Use targeted promotions, product bundles and cross-selling to encourage purchases across these categories. Review underperforming products to identify areas for improvement.  
**Expected Impact:** Increase profit from other product categories and reduce Adventure Works’ reliance on Bikes as its primary source of profit.  

5. **Establish a Customer Feedback and Performance Monitoring System**  
**Action:** Implement a consistent approach to collecting customer feedback and monitoring purchasing behaviour.  
**Strategy:** Use post-purchase surveys and feedback forms to understand customer experiences and expectations. Track key metrics such as churn rate, retention rate, repeat purchase rate and average CLV to identify changes in customer behaviour and evaluate the effectiveness of retention strategies.  
**Expected Impact:** Identify customer concerns and signs of disengagement early, allowing the business to make timely improvements to its products and customer retention strategies.  

## Limitations 
**Historical Data:** The analysis is based on historical customer and transaction data, which may not reflect current purchasing behaviour or customer preferences. 

**Customer Segmentation:** CLV and RFM-based segments provide an indication of customer value and purchasing behaviour but may not fully capture individual customer needs or reasons for disengagement.  

**Churn Measurement:** Periods of customer inactivity were used to identify disengagement. However, a lack of purchases within a given period does not necessarily mean a customer has permanently churned.  

**Profitability Analysis:** The analysis identifies differences in profit contributions across customer segments and product categories but does not establish the underlying reasons for those differences.  

## Conclusion 
This analysis highlights the importance of customer retention, particularly among high-value customers, in sustaining Adventure Works' profitability. While Bikes remains the strongest profit contributor, improving customer engagement and strengthening the performance of other product categories present opportunities for sustainable business growth.

## Dashboard
A three page dashboard that helps management understand customers value and purchasing pattern.  

**Customer Insight Page:**  
![Customer Insight Page](Visuals/Customer_Insight_Page.png) 

A drillthrough page that provides in dept look into each RFM segments and individual customers.  
![Drillthrough Page--Customer Details](Visuals/Drillthrough_Page--Customer_Details.png) 

**Product Insight Page:**  
![Product Insight Page](Visuals/Product_Insight_Page.png)  

**Customer Churn & Retention Page:**  
![Customer Churn & Retention Page](Visuals/Customer_Churn_&_Retention_Page.png)  
