select distinct c.category_name,p.product_name,
round(avg(p.unit_price )over(partition by c.category_name )::numeric,2) as avg,
p.unit_price, 
round(PERCENTILE_CONT(0.5) within group (order by p2.unit_price)::numeric,2) as median, 
case
	when p.unit_price < round(avg(p.unit_price )over(partition by c.category_name )::numeric,2) then 'Below average'
	when p.unit_price = round(avg(p.unit_price )over(partition by c.category_name )::numeric,2) then 'Equal average'
	when p.unit_price > round(avg(p.unit_price )over(partition by c.category_name )::numeric,2) then 'Above average'
end as position_avg,
case
	when p.unit_price < round(PERCENTILE_CONT(0.5) within group (order by p2.unit_price)::numeric,2) then 'Below Median'
	when p.unit_price = round(PERCENTILE_CONT(0.5) within group (order by p2.unit_price)::numeric,2) then 'Equal Median'
	when p.unit_price > round(PERCENTILE_CONT(0.5) within group (order by p2.unit_price)::numeric,2) then 'Above Median'
end as position_median
from categories c 
inner join products p
on c.category_id = p.category_id 
inner join products p2 
on c.category_id = p2.category_id 
where p.discontinued = 0
group by c.category_id,p.product_name,p.unit_price
order by c.category_name,p.product_name    
; 