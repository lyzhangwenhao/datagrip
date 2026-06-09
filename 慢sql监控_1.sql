-- 慢点位
explain
SELECT
  mapper_id,
  COUNT(*)                    AS cnt,
  ROUND(AVG(elapse), 2)       AS avg_ms,
  MAX(elapse)                 AS max_ms,
  SUM(success = b'0')         AS fail_cnt
FROM sigen_wms.zz_sys_sql_execute_log force index (idx_execute_time)
WHERE execute_time >= '2026-05-27 12:00:00'
  AND execute_time <  '2026-05-27 14:00:00'
  and sql_command_type = 'SELECT'
and elapse < 10000
GROUP BY mapper_id
HAVING cnt >= 20
ORDER BY avg_ms DESC
LIMIT 100;

ALTER TABLE sigen_wms.zz_sys_sql_execute_log
  ADD INDEX idx_exec_cmd_mapper_elapse (
    execute_time,
    sql_command_type,
    mapper_id,
    elapse
  ),
  ALGORITHM=INPLACE,
  LOCK=NONE;

select count(*) from zz_sys_sql_execute_log;

--  具体sql
select * from zz_sys_sql_execute_log
where mapper_id = 'com.sigenergy.wms.webadmin.wms.dao.SgTaskOutboundMapper.selectList'
order by elapse desc;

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

select * from zz_sys_sql_execute_log where mapper_id = 'com.sigenergy.wms.webadmin.wms.dao.SgTaskOutboundDetailMapper.selectTransferTaskList';