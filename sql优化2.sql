explain
SELECT o.id               mainId,
       o.bill_no          billNo,
       o.quantity         quantity,
       o.status           status,
       o.transaction_type transactionType,
       o.zone_code        zoneCode,
       zone.zone_name     zoneName,
       o.location_code    locationCode,
       o.org_id           orgId,
       o.region           region,
       o.country          country,
       o.delete_flag      deleteFlag,
       o.create_time      createTime,
       task.id            taskId,
       task.task_code     taskCode,
       task.product_code  productCode,
       task.quantity      detailQuantity,
       task.task_quantity taskQuantity,
       CASE
           WHEN o.status = 'C' THEN 'C'
           WHEN IFNULL(task.task_quantity, 0) = 0 THEN 'N'
           WHEN task.task_quantity < task.quantity THEN 'P'
           ELSE 'Y' END   taskStatus,
       0                  checkQty
FROM sg_task_outbound o
         LEFT JOIN sg_zone_config zone ON zone.zone_code = o.zone_code
         inner join sg_task_outbound_detail task on task.bill_no = o.bill_no
    and task.delete_flag = 0
    and task.create_time between '2026-05-17 00:00:00' and '2026-05-26 23:59:59'
WHERE o.delete_flag = 0
ORDER BY o.create_time DESC, o.bill_no desc;

analyze table sg_task_outbound;

show full processlist;

explain
SELECT count(0)
FROM sg_task_outbound o
         LEFT JOIN sg_zone_config zone ON zone.zone_code = o.zone_code
         LEFT JOIN sg_task_outbound_detail task ON task.bill_no = o.bill_no AND task.delete_flag = 0
WHERE o.delete_flag = 0
  AND task.create_time BETWEEN '2026-05-17 00:00:00' AND '2026-05-26 23:59:59'