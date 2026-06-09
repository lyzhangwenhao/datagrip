-- 慢点位
SELECT
  mapper_id,
  COUNT(*)                    AS cnt,
  ROUND(AVG(elapse), 2)       AS avg_ms,
  MAX(elapse)                 AS max_ms,
  SUM(success = b'0')         AS fail_cnt
FROM sigen_wms.zz_sys_sql_execute_log
WHERE execute_time >= '2026-05-25 00:00:00'
  AND execute_time <  '2026-05-27 00:00:00'
GROUP BY mapper_id
HAVING cnt >= 20
ORDER BY avg_ms DESC
LIMIT 100;

-- 小时趋势
SELECT
  DATE_FORMAT(execute_time, '%Y-%m-%d %H:00:00') AS hour_bucket,
  COUNT(*)                                        AS cnt,
  ROUND(AVG(elapse), 2)                           AS avg_ms,
  MAX(elapse)                                     AS max_ms,
  SUM(success = b'0')                             AS fail_cnt
FROM sigen_wms.zz_sys_sql_execute_log
WHERE execute_time >= '2026-05-25 00:00:00'
  AND execute_time <  '2026-05-27 00:00:00'
GROUP BY hour_bucket
ORDER BY hour_bucket;


select * from sg_stock where container = '1302000152_00_20260101_MS01000168_37_20260520131335650001';

select * from sg_task_outbound_detail where task_code = 'RWC20260520004580';

select task_code,count(*) from sg_task_outbound_detail
group by task_code;