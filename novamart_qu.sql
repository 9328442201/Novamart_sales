select count(OrderID) from novamart_orders;

select sum(sales) as Total_Sales,sum(cost) as Total_Cost,sum(profit) as Total_Profit from novamart_orders;

select avg(sales) from novamart_orders;

select Category,sum(sales) as Total_sales_cate from novamart_orders
group by Category;

select Category,sum(profit) as Total_Profit_cate from novamart_orders
group by Category;

select city,sum(sales) as Total_sales_city from novamart_orders
group by city;

select OrderMonth,sum(sales) as Total_Sales_Month from novamart_orders
group by OrderMonth;

select product,sum(sales) as Total_sales_cate from novamart_orders
group by product
order by sum(sales) desc
limit 10;

select product,sum(profit) as Total_profit_cate from novamart_orders
group by product
order by sum(profit) desc
limit 5;

select orderstatus,count(orderid) from novamart_orders
group by orderstatus;


select CustomerName,count(OrderID) as Total_Orders
from novamart_orders
group by CustomerName
having count(OrderID)>3;

select CustomerName,product,sum(sales) as Total_spedding from novamart_orders
group by product,CustomerName
order by sum(sales) desc
limit 10;

select product,sum(sales) as above_avg from novamart_orders
group by product
having sum(sales)>(select avg(sales) from novamart_orders)
Order by above_avg desc;

select Category,max(ProfitMargin) from novamart_orders
group by Category;
                                                  

select city,max(profit) from  novamart_orders
group by city
order by max(profit)
limit 1; 

select PaymentMethod,count(PaymentMethod)  from novamart_orders
group by PaymentMethod
order by count(PaymentMethod) desc
limit 1;

select Category,avg(rating) from novamart_orders
group by Category;

select city,avg(DeliveryDays) from novamart_orders
group by city;	




