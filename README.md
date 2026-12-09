# Retail Performance Analysis
## Project Background
This project includes information on retail orders, including sales performance, customer details, and shipment logistics.

**Dataset** : [Kaggle Dataset here](https://www.kaggle.com/datasets/shandeep777/retail-supply-chain-sales-dataset)

Insights and recommendations are provided on the following key areas:
1. Sales Performance Analysis
2. Category wise Performance Analysis
3. Regional performance Analysis

SQL Queries regarding business questions can be found here [here](files/supply_query.sql)

An iteractive PowerbI dashboard used to report and explore trends can be found here [here](files/supply_bi.pbix)

## Data Structure & Initial Checks
![schema](images/schema2.png)

The dataset consists of two primary tables containing Retail orders and calendar table information. A description of each table is as follows:

**Retail order dataset:**

Row Count: 9,994 rows

Column Count: 23 columns

Key fields include:

Order ID, Order Date, Ship Date, Ship Mode
Customer ID, Customer Name, Segment
Product ID, Category, Sub-Category, Product Name
Sales, Quantity, Discount, Profit 
Region, State, City, Postal Code 
Returned,Retail Sales People

**Calendar table:**
consists of datetime of orders.

Key fields include:
Date, Year, Quarter, Month, Week of Year, Day of Week
Quarter (Q), Quarter & Year, Month & Year, Day Name


## Tools & Technologies

| Tool            | Purpose                                            |
| --------------- | -------------------------------------------------- |
| **SQL**         | Data exploration, validation and business analysis |
| **Power BI**    | Interactive dashboards and reporting               |
| **DAX**         | KPI and analytical measure creation                |
| **Power Query** | Data transformation                                |


## Executive Summary
### Overview of Findings
![overview](images/d1.png)
![overview](images/d2.png)
![overview](images/d3.png)
![overview](images/d4.png)

The dataset shows a 14.8% increase in sales and a 28% increase in orders, along with a slight drop in profit. Office Supplies is the best-performing sub-category. New York City is one of the most profitable cities during the current year. Chairs have had the highest sales among all items. The starting days of every month have a longer order-to-ship lead time.

## Insights Deep Dive
1. Sales Performance Analysis: 

- **Insight 1.**
Profit drops after 20% discount

    ![profit](images/profit.png)

    When the discount is 0%, profit is at its maximum. After giving up to a 10% discount, profit declines instantly. At a 20% discount, profit gets a slight jump and then declines into negative territory.

- **Insights 2.**
Inventory sold shows an increasing trend

    ![inventory 1](images/inventory%201.png)
    ![inventory 2](images/inventory%202.png)
    ![inventory 3](images/inventory%203.png)

    Inventory sold increased remarkably after 2015, whereas before 2015 there was only a slight increase. Monthly, February has the lowest sales and December is the highest-selling month. Weekly, the third day of the week shows the lowest point of sales.

2. Category wise Performance Analysis:

- **Insight 1.** Bookcases show the lowest YoY profit percentage growth

    ![categ 1](images/category%201.png)
    The sub-categories Bookcases, Machines, Tables, Binders, Supplies, and Appliances have a negative profit percentage, and customers' AOV has also decreased from last year.

- **Insight 2.** Second Class is the best performing ship mode

    ![categ 2](images/category%202.png)
    Same Day ship mode has a 0.88-day lead time, but it has a high return rate (11.79%) and generates less profit.

    Second Class has an average 30.5-day lead time, the lowest return rate (6.89%), and the highest profit margin among all ship modes.

- **Insight 3.** Furniture Category has high return rates

    ![categ 3](images/category%203.png)

3. Regional Performance Analysis:
- **Insight 1.** Ease and West regions are best in sales and return rate are high in West region

    ![region1](images/region_1.png) ![region2](images/region_2.png)

    The East region holds 30.1% and the West region holds 29.2% of sales in the United States, so promotions should be run in these regions. The return rate in the West region is the highest at 17.35%; reducing this with effective solutions will result in increased sales in this region.

## Recommendations
- Discounts should be capped at 20% and A/B testing can help determine whether higher discounts should be given.

- Keep less stock of products that have a negative YoY profit percentage.

- Reviewing product quality or customer feedback can help address high return rates in the East region.


## How use it?
1. Clone/download this repository.
2. Open **supply_bi.pbix** in **Power BI Desktop**.
3. Explore the report pages
