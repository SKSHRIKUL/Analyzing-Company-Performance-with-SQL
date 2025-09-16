select distinct c.category_name,
case
	when s.country in ('Spain', 'Italy' , 'Norway' , 'Sweden' , 'France' , 'Netherlands' , 'UK' , 'Denmark' , 'Finland','Germany') then 'Europe'
	when s.country in ('USA' , 'Brazil' , 'Canada') then 'America'
	when s.country in ('Australia' , 'Japan' , 'Singapore') then 'Asia-pacific'
end as continents,sum(p.unit_on_order) as unit_on_order,sum(p.unit_in_stock ) as unit_in_stock,sum(p.reorder_level ) as reorder_level
from  products p
right join categories c 
on p.category_id = c.category_id
inner join  suppliers s 
on p.supplier_id = s.supplier_id 
group by c.category_name,continents
order by category_name 
;
