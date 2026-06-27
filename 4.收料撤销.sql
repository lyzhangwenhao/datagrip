set @asn_code = 'RG202606151412001';

-- 收料主表
update sg_asn_head_info set w_status = 'NEW'
where asn_code = @asn_code;

-- 收料详情表
update sg_asn_detail_info set w_status = 'NEW', rcv_qty = 0
where asn_code = @asn_code;

-- 收料记录表
update sg_asn_receive_record set delete_flag = 1
where asn_code = @asn_code;

-- 收料跨行表
update sg_asn_receive_record_cross_line set delete_flag = 1
where asn_code = @asn_code;

-- 托盘表
update sg_pallet_receiving_record set releate_order = null
where releate_order = @asn_code;


