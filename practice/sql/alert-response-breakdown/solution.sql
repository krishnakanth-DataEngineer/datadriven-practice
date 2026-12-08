with total_alrt as(
select
  svc_name,
  count(*) as total_alerts
from alert_events
group by svc_name
),


critical as (select
  svc_name,
  count(*) as crtical_count
from alert_events
where lower(severity)='critical'
group by svc_name),

high as (select
  svc_name,
  count(*) as high_count
from alert_events
where lower(severity)='high'
group by svc_name),

unacked as (select
  svc_name,
  count(*) as unacked_count
from alert_events
where ack_by is Null
group by svc_name),

avg_alrets as (select
  svc_name,
  count(*)/count(distinct status) as avg_per_status
from alert_events
group by svc_name)

select 
  t.svc_name,
  t.total_alerts,
  coalesce(c.crtical_count,0) as critical_count,
  coalesce(h.high_count,0) as high_count,
  coalesce(u.unacked_count, 0) as unacked_count,
  coalesce(a.avg_per_status, 0) as avg_per_status
from total_alrt t left join critical c
on t.svc_name=c.svc_name
left join high h
on t.svc_name=h.svc_name
left join unacked u
on t.svc_name=u.svc_name
left join avg_alrets a
on t.svc_name=a.svc_name
order by t.total_alerts desc
