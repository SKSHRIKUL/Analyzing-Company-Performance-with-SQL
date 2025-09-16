select   e.first_name ||' ' ||e.last_name as emp_name,age(e.hire_date,e.birth_date ) as emp_age_on_hire ,e2.first_name||' '||e2.last_name  as manager,e.title as emp_title,e2.title as manager_title 
from employees e
left join employees e2 on e.reports_to = e2.employee_id
group by emp_name,manager,manager_title,emp_title,emp_age_on_hire 
order by emp_name,emp_age_on_hire  asc 
 ; 