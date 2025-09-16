select distinct p.product_name,p.unit_price as current_price,od.unit_price as initial_price,
((p.unit_price - od.unit_price)*100 / od.unit_price)::int as percent
from products p 
inner join order_details od on p.product_id = od.product_id 
where ((p.unit_price - od.unit_price)*100 / od.unit_price)::int not between 20 and 30
order by "percent" asc
;