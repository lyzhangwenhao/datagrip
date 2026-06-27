-- 聚合领料扫描
set @param1 = '/wms/admin/wms/sgProductionPickBind/mobile/materials';
-- 聚合领料提交
set @param2 = '/wms/admin/wms/sgProductionPickBind/submitBindByAgg';
-- 联合收料扫描
set @param3 = '/wms/admin/wms/asn/jointReceiveMaterialScan';
-- 联合收料提交
set @param4 = '/wms/admin/wms/asn/jointReceiveMaterial';
-- 托盘绑定
set @param5 = '/wms/admin/wms/sgPalletReceivingRecord/batchBind';
-- 出库
set @param6 = '/wms/admin/wms/taskOutboundDetail/outboundNew';
-- 成品入库
set @param7 = 'wms/admin/wms/finishedGoods/inBound/operateAdd';

-- 移托
set @param8 = '/admin/wms/pallet/move/operate/new';

set @param = @param8;

-- 操作记录
select request_arguments,
       response_result,
       sys_user.login_name,
       sys_user.show_name as '操作人',
       error_msg as '异常信息',
       elapse as '耗时',
       operation_time,
       request_url,
       trace_id,
       session_id,
       request_method
from zz_sys_operation_log left join sys_user on zz_sys_operation_log.operator_id = sys_user.user_id
where request_url = @param
order by operation_time desc;