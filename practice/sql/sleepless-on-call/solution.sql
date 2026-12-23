select
  svc_name,
  count(*) as total_alerts,
  count(
        case when lower(severity) = 'critical' then 1 end
        ) as critical_count,
  count(
        case when lower(severity) = 'high' then 1 end
        ) as high_count,
   count(
        case when ack_by is Null then 1 end
        ) as high_count,
    count(*)/count(distinct status) as avg_per_status
from 
  alert_events
group by svc_name
order by total_alerts desc
