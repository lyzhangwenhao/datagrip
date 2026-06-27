set @task_code = 'SCLL20260613000668%';

-- 出库主表
select * from sg_task_outbound
where bill_no like @task_code;
-- 出库详情表
select * from sg_task_outbound_detail
where bill_no like @task_code;
-- 出库记录表
select * from sg_task_outbound_record
where bill_no like @task_code;