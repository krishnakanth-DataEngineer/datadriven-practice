select 
  nspace,
  count(*) as failing_pods
from k8s_pods
where lower(status) in("error","crashloopbackoff")
group by nspace
having count(*)>12
