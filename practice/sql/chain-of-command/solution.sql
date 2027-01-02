with recursive managers as(
  select
    employee_id,
    emp_name,
    0 as depth,
    emp_name as path
    from employees
    where manager_id is Null
  union all
  select 
    a.employee_id,
    a.emp_name,
    b.depth+1,
    concat(b.path,"/",a.emp_name) as path
    
    from employees a
    join managers b
    on a.manager_id =b.employee_id
)

select * from managers order by path
