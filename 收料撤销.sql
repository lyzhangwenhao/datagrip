set @asnCode = 'RG202605201606001';

-- 收料主表
update sg_asn_head_info set w_status = 'NEW'
where asn_code = @asnCode;

-- 收料详情表
update sg_asn_detail_info set w_status = 'NEW', rcv_qty = 0
where asn_code = @asnCode;

-- 收料记录表
update sg_asn_receive_record set delete_flag = 1
where asn_code = @asnCode;

-- 收料跨行表
update sg_asn_receive_record_cross_line set delete_flag = 1
where asn_code = @asnCode;

-- 托盘表
update sg_pallet_receiving_record set releate_order = null
where releate_order = @asnCode;


