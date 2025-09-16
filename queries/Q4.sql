select to_char(o.order_date,'YYYY-MM') as date,count(o.order_id) as number_of_orders,sum(o.freight )::int as total_number_of_freight from orders o
where o.order_date between '1997-01-01' and '1998-12-31'
group by date
having count(o.order_id )>35
order by total_number_of_freight desc
;