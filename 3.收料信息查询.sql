set @asn_code = 'RG202606221523005';
-- 主表
select *
from sg_asn_head_info
where asn_code = @asn_code;

-- 详情表
select *
from sg_asn_detail_info
where asn_code = @asn_code;

-- 记录表
select *
from sg_asn_receive_record
where asn_code = @asn_code;

-- 跨行表
select *
from sg_asn_receive_record_cross_line
where asn_code = @asn_code;

-- 记录表(跨行数据)
select *
from sg_asn_receive_record
where container in (select container
                    from sg_asn_receive_record_cross_line
                    where asn_code = @asn_code);

-- 库存表
select sg_stock.*
from sg_stock
where container in (select container
                    from sg_asn_receive_record
                    where asn_code = @asn_code
                    union all
                    select container
                    from sg_asn_receive_record
                    where container in (select container
                                        from sg_asn_receive_record_cross_line
                                        where asn_code = @asn_code));

-- 托盘表
select sg_pallet_receiving_record.*
from sg_pallet_receiving_record
where container in (select container
                    from sg_asn_receive_record
                    where asn_code = @asn_code
                    union all
                    select container
                    from sg_asn_receive_record
                    where container in (select container
                                        from sg_asn_receive_record_cross_line
                                        where asn_code = @asn_code));