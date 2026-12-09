



 -- yearly orders
with order_cte as
(select year(order_date) as order_year,count(order_id) as total_order
from supply_data
group by year(order_date))

select order_year,total_order,lag(total_order) over(order  by order_year asc),
((total_order - lag(total_order) over(order  by order_year asc))*100/lag(total_order) over(order  by order_year asc)) as yearly_growth
from order_cte
;

-- monthly orders
select year(order_date),month(order_date),count(order_id) as orders
from supply_data
group by year(order_date),month(order_date)
order by year(order_date) asc,orders asc;

-- sales yearly
with sale_cte as
(select year(order_date) as order_year,sum(sales) as total_sale
from supply_data
where Returned <> "Yes"
group by year(order_date))
select order_year,total_sale,lag(total_sale) over(order by order_year asc),
((total_sale - lag(total_sale) over(order  by order_year asc))*100/lag(total_sale) over(order  by order_year asc)) as yearly_growth
from sale_cte
;

-- profit 
with profit_cte as
(select year(order_date) as order_year,sum(profit) as total_profit
from supply_data
where Returned <> "Yes"
group by year(order_date))
select order_year,total_profit,lag(total_profit) over(order by order_year asc),
((total_profit - lag(total_profit) over(order  by order_year asc))*100/lag(total_profit) over(order  by order_year asc)) as yearly_growth
from profit_cte
;

-- AOV
with aov_cte as
(select year(order_date) as order_year,sum(case when Returned <> "returned" then sales end)/count(distinct order_id) as aov
from supply_data

group by year(order_date))

select order_year,aov,lag(aov) over(order by order_year asc),
((aov - lag(aov) over(order  by order_year asc))*100/lag(aov) over(order  by order_year asc)) as yearly_growth
from aov_cte
;




-- Profit pct
with profit_pct_cte as
(select year(order_date) as order_year,sum(profit)*100/sum(sales) as profit_pct
from supply_data
where Returned <> "Yes"
group by year(order_date))

select order_year,profit_pct,lag(profit_pct) over(order by order_year asc),
((profit_pct - lag(profit_pct) over(order  by order_year asc))*100/lag(profit_pct) over(order  by order_year asc)) as yearly_growth
from profit_pct_cte
;

-- product category wise profit_pct and aov
with pro_cte as
(select year(order_date) as order_year,Category,sum(profit)*100/sum(sales) as profit_pct,sum(sales)/count(order_id) as aov
from supply_data
where Returned <> "Yes"
group by year(order_date),Category)

select 
order_year,Category,aov,lag(aov) over(partition by Category order by order_year),
(aov - lag(aov)over(partition by Category order by order_year))*100/lag(aov) over(partition by Category  order by order_year),
profit_pct,lag(profit_pct) over(partition by Category order by order_year),
(profit_pct - lag(profit_pct)over(partition by Category order by order_year))*100/lag(profit_pct) over(partition by Category  order by order_year)
from pro_cte
group by Category,order_year
;

-- Product subcategory wise profit_pct and aov
with product_subcate_cte as
(select year(order_date) as order_year,`Sub-Category`,sum(profit)*100/sum(sales) as profit_pct,sum(sales)/count(order_id) as aov
from supply_data

where  Returned <> "Yes" and Category = "Furniture"
group by year(order_date),`Sub-Category`)

select 
order_year,`Sub-Category`,aov,lag(aov) over(partition by `Sub-Category` order by order_year),
(aov - lag(aov)over(partition by `Sub-Category` order by order_year))*100/lag(aov) over(partition by `Sub-Category`  order by order_year),
profit_pct,lag(profit_pct) over(partition by `Sub-Category` order by order_year),
(profit_pct - lag(profit_pct)over(partition by `Sub-Category` order by order_year))*100/lag(profit_pct) over(partition by `Sub-Category`  order by order_year)
from product_subcate_cte
group by `Sub-Category`,order_year
;

-- product level profit_pct
with product_subcate_cte as
(select year(order_date) as order_year,`Product Name`,sum(profit)*100/sum(sales) as profit_pct,sum(sales)/count(order_id) as aov
from supply_data
where `Sub-Category` = "Bookcases" and Returned <> "Yes"
group by year(order_date),`Product Name`)

select 
order_year,`Product Name`,aov,lag(aov) over(partition by `Product Name` order by order_year),
(aov - lag(aov)over(partition by `Product Name` order by order_year))*100/lag(aov) over(partition by `Product Name`  order by order_year),
profit_pct,lag(profit_pct) over(partition by `Product Name` order by order_year),
(profit_pct - lag(profit_pct)over(partition by `Product Name` order by order_year))*100/lag(profit_pct) over(partition by `Product Name`  order by order_year) profit_diff
from product_subcate_cte
group by `Product Name`,order_year
order by profit_diff asc
;


-- best profit category and subcategory
select Category, sum(profit)/sum(sales)*100 as profit_pct
from supply_data
where Returned <> "Yes"
group by Category
order by profit_pct desc;

select `Sub-Category`, sum(profit)/sum(sales)*100 as profit_pct
from supply_data
where Returned <> "Yes"
group by `Sub-Category`
order by profit_pct desc;


-- Return Rate
select count(order_id) as total_orders ,count(case when Returned = "Yes" then order_id end) as returned_orders,
round(count(case when Returned = "Yes" then order_id end)*100/nullif(count(order_id),0),2) as return_rate
from supply_data;

-- subcategory wise return rate
select `Sub-Category`,count(order_id) as total_orders ,count(case when Returned = "Yes" then order_id end) as returned_orders,
round(count(case when Returned = "Yes" then order_id end)*100/nullif(count(order_id),0),2) as return_rate
from supply_data
group by `Sub-Category`;

-- which sales person is in profit
select `Retail Sales People`,sum(sales),count(order_id),count(case when Returned = "Yes" then order_id end),
sum(profit) - sum(case when Returned = "Yes" then profit end)
from supply_data
group by `Retail Sales People`;


-- Region wise sales, return_rate and profit_margin
select Region, sum(sales),round(count(case when Returned = "Yes" then order_id end)*100/nullif(count(order_id),0),2) as return_rate,
sum(case when Returned <> "Yes" then Profit end)*100/sum(case when Returned <> "Yes" then Sales end)
from supply_data
group by Region;

-- Cities where Highest return rate
select  City,sum(case when Returned <> "Yes" then Sales end),round(count(case when Returned = "Yes" then order_id end)*100/nullif(count(order_id),0),2) as return_rate
from supply_data
group by City
order by return_rate desc;

-- New York City is most profitable city
select  City,sum(profit) as profits
from supply_data
where returned <> "Yes"
group by City
order by profits desc;

-- Segment wise analysis
select Segment,count(distinct customer_id),round(count(case when Returned = "Yes" then order_id end)*100/nullif(count(order_id),0),2) as return_rate,
sum(case when Returned <> "Yes" then Sales end) as revenue,sum(case when Returned <> "Yes" then Profit end)*100/sum(case when Returned <> "Yes" then Sales end) as profit_margin
from supply_data
group by Segment;


-- starting 12days in every month have high shipment time
select order_date,avg(datediff(Ship_date,order_date))
from supply_data
group by order_date
order by order_date asc;

-- shipping mode analysis
select `Ship Mode`,avg(datediff(Ship_date,order_date)),sum(case when Returned <> "Yes" then profit end),sum(case when Returned <> "Yes" then profit end)*100/sum(case when Returned <>"Yes" then Sales end) as profit_margin,
round(count(case when Returned = "Yes" then order_id end)*100/nullif(count(order_id),0),2) as return_rate
from supply_data
group by `Ship Mode`
;

-- Most profitable customer
select Customer_name,round(count(case when Returned = "Yes" then order_id end)*100/nullif(count(order_id),0),2) as return_rate,
sum(case when Returned <> "Yes" then profit end) as profit,sum(case when Returned <> "Yes" then sales end) as sales
from supply_data
group by customer_name
order by profit desc;


-- Days_to_ship vs Quantity
select distinct Quantity,avg(datediff(Ship_date,order_date))
from supply_data
group by Quantity
order by Quantity asc
;

-- Seasonality demand by category
select Category,order_date,sum(Quantity)
from supply_data
group by Category,order_date
order by Category asc;

-- Monthly Demand in each Category
select Category,Month(order_date),sum(Quantity)
from supply_data
group by Category,Month(order_date)
order by Category;

-- Quarterly Inventory Demand
select Category,Year(order_date),quarter(order_date),sum(Quantity)
from supply_data
group by Category,year(order_date),quarter(order_date)
order by Category;


-- supply chain volume by year
select Category,Year(order_date),sum(Quantity)
from supply_data
group by Category,Year(order_date)
order by Category;

-- Return rate yearly change
select Year(order_date),round(count(case when Returned = "Yes" then order_id end)*100/nullif(count(order_id),0),2) as return_rate
from supply_data
group by Year(order_date)
order by Year(order_date);

-- Return rate category wise
select Category,round(count(case when Returned = "Yes" then order_id end)*100/nullif(count(order_id),0),2) as return_rate
from supply_data
where year(order_date) = 2017
group by Category
order by Category;

-- discount more than 30% leads to drop in profit
select Discount, sum(Profit)
from supply_data
group by Discount 
order by discount;

-- discount more than 20% have low profit in subcategories
select distinct `Sub-Category`, discount as disc,sum(profit)
from supply_data
group by `Sub-Category`,disc
order by `Sub-Category`;



select distinct Region, discount as disc,sum(profit)
from supply_data
where returned <> "Yes"
group by Region,disc
order by Region;




select * from supply_data;

