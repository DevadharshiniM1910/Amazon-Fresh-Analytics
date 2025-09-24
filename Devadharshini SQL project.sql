Create database amazon;
use amazon;

SELECT * FROM amazon.suppliers;
select * from superstore;
select * from amazon.products;
select * from amazon.orders;
select * from amazon.reviews;
select * from amazon.products;
select * from amazon.customers;
select * from amazon.order_details;

#2
alter table amazon.orders
add constraint  primary Key(Orderid);

Select*from amazon.orders
where orderId = "61cccfc5-d6dc-48e4-bb76-1c02fc237bc1";

delete from amazon.orders
where orderID = "61cccfc5-d6dc-48e4-bb76-1c02fc237bc1" and DiscountApplied is NULL;

set sql_safe_updates = 0;



alter table amazon.products
add constraint primary key(Pid);

alter table amazon.customers
add constraint primary key(CustomerID);

alter table amazon.suppliers
add constraint primary key(SupplierID);

alter table amazon.reviews
add constraint primary key(ReviewID);

alter table amazon.produCts
add CategoryID varchar(50);

create database Amazon;
Use Amazon;
select*from customers;

#task #3
select * from Amazon.customers
where city = "Patelberg";

select*from amazon.products
where category = "Fruits";
#task #4
create table Amazon.customertask4(
CustomerID varchar(50) primary key,
Customer_Name varchar(50) unique key,
Gender varchar(50),
Contact_No varchar(15),customertask4
Address varchar(50),
Age int  not null check (Age>18));

task #5
select * from Amazon.products;
alter table Amazon.products
rename column ï»¿ProductID to ProductID;
insert into Amazon.products(
ProductID, ProductName, Category, SubCategory, PricePerUnit, StockQuantity, SupplierID) values
("2aa28375-c563-41b5-aa33-8e2c2e0f4drtu9", "Howerver Nut", "Nuts", "Sub-Nuts-1", 899, 500, "0658c953-98c4-4d00-bf29-4fbfe4aca4drtu9"),
("2aa28375-c563-41b5-aa33-8e2c2e0f5erqtas7", "Live Juice", "Juice", "Sub-Juice-4", 180, 899, "0658c953-98c4-4d00-bf29-4fbfe4ac5erqtas7"),
("2aa28375-c563-41b5-aa33-8e2c2e0f6hijbs13", "Ten Choco", "Choco", "Sub-Choco-8", 586, 1319, "0658c953-98c4-4d00-bf29-4fbfe4ac6hijbs13");

task #6
Use Amazon;
select* from Amazon.products;
update Amazon.products
Set StockQuantity = 250
Where ProductID = "2aa28375-c563-41b5-aa33-8e2c2e0f4db9";
select* from Amazon.products
where ProductID = "2aa28375-c563-41b5-aa33-8e2c2e0f4db9";
Set sql_safe_updates=0;
select* from Amazon.suppliers;
alter table Amazon.suppliers
rename column ï»¿SupplierID to SupplierID;

task #7
delete from Amazon.suppliers
where city = "Schneidermouth";

task #8
select* from Amazon.reviews;
alter table amazon.reviews
rename column ï»¿ReviewID to ReviewID;

alter table amazon.reviews
add check (rating >=1 and rating <= 5);  

alter table amazon.customers
modify PrimeMember varchar(50)
 default "No";     
 
#task #9
delete from Amazon.orders
where Orderid = "72e44860-dbd3-4013-a9f6-ce773ab0614a"and DiscountApplied IS NULL;
SET SQL_SAFE_UPDATES=0;
select* from Amazon.orders
where OrderDate > "2024-01-01";

select* from Amazon.reviews;
SELECT ProductID, AVG(Rating) AS Avg_Rating FROM Reviews
GROUP BY ProductID
HAVING AVG(Rating) > 4;

select* from Amazon.order_details;
SELECT productId,totalquantity,
RANK() OVER (ORDER BY totalquantity DESC) AS SalesRank
FROM 
(SELECT productid,SUM(quantity) AS totalquantity 
FROM amazon.order_details GROUP BY Productid) AS CADD
ORDER BY totalquantity desc; 

task#10
select*from Amazon.customers;
alter table Amazon.customers
rename column ï»¿CustomerID to CustomerID;
select CustomerID, (orderAmount +DeliveryFee) as spenting from amazon.orders;
select a.Name, sum(OrderAmount + DeliveryFee)  as spenting from amazon.customers as a
inner join amazon.orders as b
on a.CustomerID = b.CustomerID
group by a.CustomerID
#b
select CustomerID, (OrderAmount + DeliveryFee)  as spenting ,
rank() over(partition by CustomerID
order by (OrderAmount + DeliveryFee)  desc) as RankNo from amazon.orders;    

#c
select CustomerID, (OrderAmount + DeliveryFee) as spenting from amazon.orders
where (OrderAmount + DeliveryFee)  > 5000;
#task11
select*from Amazon.order_details;
alter table Amazon.order_details
rename column ï»¿OrderID TO Orderid;
#1
select * from Amazon.order_details;
select *,((Quantity * UnitPrice)- Discount) as Totalrevenue from amazon.order_details as a
inner join amazon.orders as b
on a.Orderid = b.Orderid;
#2
select * from amazon.orders
where OrderDate = "2025-01-01";
#3
select ProductID, ProductName, StockQuantity, SupplierID from amazon.products
where StockQuantity > 0;

task#12
#1
create table amazon.categories(
ProductID varchar(50) Not Null Primary Key,
Category varchar(50),
Subcategory varchar(50));

alter table amazon.Categories
add CategoryID varchar(50);
alter table amazon.categories
add constraint primary key(CategoryID);

#2
alter table amazon.categories
add constraint foreign key(ProductID)
References amazon.products(ProductID);
#task 12
a
create table amazon.categories(
ProductID varchar(50) Not Null Primary Key,
Category varchar(50),
Subcategory varchar(50));
alter table amazon.Categories
add CategoryID varchar(50);
alter table amazon.categories
add constraint primary key(CategoryID);
b
alter table amazon.categories
add constraint foreign key(ProductID)
References amazon.products(ProductID);

task#13
#1
select ProductName, revenue from
(select b.ProductName,sum((Quantity*UnitPrice)- Discount) as revenue 
from amazon.order_details as a
inner join amazon.products as b
on a.ProductID = b.ProductID
group by b.ProductName
order by revenue desc limit 3)
as top3Products; 

#2
alter table amazon.customers
rename column ï»¿CustomerID TO customerid;


select * from amazon.customers
where CustomerID not in (select distinct CustomerID from amazon.orders);

task#14
#2
select Category, count(b.OrderID) from amazon.products as a
inner join amazon.order_details as b
on a.ProductID = b.ProductID
group by Category
order by count(b.OrderID) desc
limit 3;


alter table amazon.products
add Column CategoryID varchar(50);









