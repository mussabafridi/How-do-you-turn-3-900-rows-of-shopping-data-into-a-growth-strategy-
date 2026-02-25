select * 
from customer_shopping_behavior;

select gender, sum(purchase_amount) as revenue
from customer_shopping_behavior
group by gender;

select customer_id, purchase_amount 
from customer_shopping_behavior
where discount_applied = 'Yes' and purchase_amount >= (select AVG 
(purchase_amount) from customer_shopping_behavior);



select item_purchased,round(avg(review_rating::numeric),2) as "avg_rating"
from customer_shopping_behavior
group by item_purchased
order by avg(review_rating) desc
limit 5;

select shipping_type,round(avg(purchase_amount),2)
from customer_shopping_behavior
where shipping_type in ('Standard','Express')
group by shipping_type;


select subscription_status,count(customer_id) as total_customer,
ROUND (AVG (purchase_amount), 2) as avg_spend,
ROUND (SUM(purchase_amount), 2) as total_revenue
from customer_shopping_behavior
group by subscription_status
order by total_revenue, avg_spend desc;

select item_purchased,
ROUND (100 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) as discount_rate
from customer_shopping_behavior
group by item_purchased
order by discount_rate desc
limit 5;


