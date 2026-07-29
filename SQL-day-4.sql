use school;
select*from sales;

-- profit desc
select*from sales order by profit desc;
select*from sales where category is null;
select*from sales where category is not null; 

select*from sales where discount is null;
select*from sales order by sales desc limit 5;
select*from sales order by sales desc limit 1,1;
-- 2nd largest
select*from sales order by sales desc limit 1,2;
-- 3rd largest sales
select*from sales order by sales desc limit 1,3;

-- try to find 4th and 5th largest
-- profit where region is east
select*from sales where region='east' order by profit desc limit 3,2;

-- try to find it out 4th largest quantity
-- where subcategory='phones'
select*from sales where subcategory='phones' order by quantity desc limit 3,1;

-- in
select*from sales where subcategory in('paper','phones','art');
select*from sales where region in('south','east');

-- profit in between 0 to 5
select*from sales where profit between 0 and 5;

-- try to find quantity between 5 to 10
-- where category='technology'
select*from sales where category='technology' and quantity between 5 and 10;

-- based on like 
-- find out west region
select*from sales where region like 'w%';
select*from sales where region like '%es%';
select*from sales where region like 'w___';

-- try to find out category='technology'
select*from sales where category like '%y';
select*from sales where category like 't%';
select*from sales where category like 't_________';
select*from sales where category like '%ech%';

-- count
-- how many unique subcategory is there
select count(distinct subcategory) as no_of_subcategory from sales;
select count(distinct region) from sales;

-- how many times the phones related data is there
select count(*) from sales where subcategory='phones';

-- how many data is related to east
select count(*) from sales where region='east';

-- find out the total sales
select sum(sales) from sales;
select round(sum(sales),2) from sales;

-- find total profit where region is east
select sum(sales) from sales where region='east';

-- try to find out avg quantity where 
-- region is east
-- category is technology
select avg(quantity) from sales where region='east' and category='technology';

-- minimum sales where subcategory='phones'
-- maximum profit where subcategory='art'
select min(sales) from sales where subcategory='phones';
select max(profit) from sales where subcategory='art';

-- total sales based on region
select region,sum(sales) from sales group by region;

-- find put the total quantity for 
-- each and every category 
select sum(quantity),category from sales group by category;

-- try to find out minimum sales
-- based on subcategory
select subcategory,min(sales)from sales group by subcategory having min(sales)>5;


-- avg selling price of of cars for each brand
select*from cars;
select brand,avg(selling_price)as avg_price from cars group by brand;

-- calculate the total selling price grouped by fuel type
select fuel,sum(selling_price) as total_selling_price from cars group by fuel;

-- find the number of cars available for each brand
select brand,count(brand)as available_cars from cars group by brand;
select count(*) as no_of_car,brand from cars group by brand;

-- find out the brand that have more than one car 
select count(*) as no_of_car,brand from cars group by brand having no_of_car>1; 

-- identify the owner type where the total selling price of cars exceeds 1,000,000
select owner,sum(selling_price) from cars group by owner having sum(selling_price)>1000000;