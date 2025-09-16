select o.ship_country ,round(avg(o.shipped_date-o.order_date),2) as average_days,count(o.order_id) as number_of_orders
from orders o 
where o.order_date between '1998-01-01' and '1998-12-31'
group by o.ship_country
having avg(o.shipped_date-o.order_date)>'5' and count(o.order_id) > '10'
order by o.ship_country asc
 ;