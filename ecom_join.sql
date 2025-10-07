select * from sales
select * from customer
select * from product
select * from ecom_data

select * from sales as s
inner join product as p 
on s.product_id = p.product_id

select * from sales as s where product_id in (select product_id from product)

select * from sales as s 
left join product as p 
on s.product_id = p.product_id
where category = 'Technology' and sales > 1000

select * from sales as s where product_id in (select product_id from product where category = 'Technology' and sales > 1000)

select * from sales as s 
right join customer as c 
on s.cust_id = c.cust_id
where qty >= 7 and profit >=566

select * from sales as s where cust_id in (select cust_id from customer where qty >= 7 and profit >= 566)

select e.id, e.order_id,e.cust_id,e.sales,e.segment,e.age from ecom_data as e
full join sales as s
on e.ship_date = s.ship_date
where age < 20 and s.sales > 1000 and s.profit > 1000

select e.id,s.profit,e.order_id,e.cust_id,e.sales,e.segment,e.age from ecom_data as e where ship_date in (select ship_date from sales as s where age < 20 and s.sales > 1000 and s.profit > 1000 )

select avg(e.sales) from ecom_data as e 
join sales as s 
on e.order_id = s.order_id
where s.sales > 500
group by e.sales

select avg(e.sales) from ecom_data as e where order_id in (select order_id from sales as s where sales > 500) group by e.sales

select count(order_id), ship_mode from sales as s
inner join   product as p  
on s.product_id = p.product_id
group by ship_mode
having count(order_id)>100

select count(order_id), ship_mode from sales where product_id in (select product_id from product) group by ship_mode having count(order_id)>100

select sum(sales),qty from sales as s 
inner join product as p
on s.product_id = p.product_id
group by qty 
having sum(sales) > 1000

select sum(sales),qty from sales where product_id in (select product_id from product) group by qty having sum(sales) > 1000

select sum(s.sales), c.segment from sales as s
inner join customer as c
on s.cust_id = c.cust_id
group by c.segment
having sum(sales) > 80000

select sum(s.sales), (select segment from customer as c where c.cust_id= s.cust_id ) from sales as s group by segment having sum(sales) > 80000

select * from sales as s
inner join   product as p
on s.product_id = p.product_id
where category= 'Furniture' and qty=3

select * from sales as s where product_id in (select product_id from product where category= 'Furniture' and qty= 3 )


