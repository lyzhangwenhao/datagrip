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
         LEFT JOIN sg_task_outbound_detail task ON task.bill_no = o.bill_no AND task.delete_flag = 0
WHERE o.delete_flag = 0
  AND task.create_time between '2026-05-17 00:00:00' and '2026-05-26 23:59:59'
ORDER BY o.create_time DESC, o.bill_no desc;


ALTER TABLE sg_task_outbound_detail
  ADD INDEX idx_detail_del_ct_bill (delete_flag, create_time, bill_no),
  ALGORITHM=INPLACE,
  LOCK=NONE;

ALTER TABLE sg_task_outbound
  ADD INDEX idx_detail_del_ct_zc_bill (delete_flag, create_time, zone_code, bill_no),
  ALGORITHM=INPLACE,
  LOCK=NONE;

ALTER TABLE sg_task_outbound
  ADD INDEX idx_outbound_del_bill (delete_flag, bill_no),
  ALGORITHM=INPLACE,
  LOCK=NONE;

analyze table sg_task_outbound;

SHOW FULL PROCESSLIST;

select count(*) from zz_sys_sql_execute_log;
SELECT
        distinct task.id taskId,
        task.task_code taskCode,
        task.bill_no billNo,
        task.product_code productCode,
        material_inquiry.material_name productName,
        material_inquiry.specification,
        task.quantity quantity,
        (
        CASE
        WHEN oho.status = 'C' THEN 'C'
        WHEN IFNULL(task.task_quantity, 0) = 0 THEN 'N'
        WHEN task.task_quantity < task.quantity THEN 'P'
        ELSE 'Y'
        END
     ) taskStatus,
        (
        CASE
        WHEN oho.transaction_type IS NOT NULL AND oho.transaction_type != '' THEN oho.transaction_type
        WHEN task.task_code LIKE 'MESC%' THEN '14'
        WHEN task.task_code LIKE 'DBC%' THEN 'TRANSFER'
        WHEN task.bill_no IS NOT NULL AND task.bill_no != '' THEN '5'
        ELSE '5'
        END
     ) transactionType,
        oho.zone_code zoneCode,
        zone.zone_name zoneName,
        task.task_quantity taskQuantity,
        task.create_time createTime

        FROM sg_task_outbound_detail task
        LEFT JOIN sg_task_outbound oho ON task.bill_no = oho.bill_no AND oho.delete_flag = 0
        LEFT JOIN sg_zone_config zone ON oho.zone_code = zone.zone_code
        LEFT JOIN sg_material_inquiry_info material_inquiry
        ON task.product_code = material_inquiry.material_code
        LEFT JOIN sg_transfer_order_detail tod ON task.task_code=tod.outbound_task_code
        LEFT JOIN sg_transfer_order tro on tro.order_no = tod.order_no
        WHERE task.delete_flag=0


            AND (tod.order_no = 'ZJDB038805' OR tro.bill_no = 'ZJDB038805')


        order by task.create_time desc;


kill 1901503;
kill 1906355;
kill 1908578;
kill 1908741;
kill 1915427;
kill 1918342;
kill 2029119;

show full processlist ;