set @agg_no = 'AGG20260519000001';

-- 聚合单主表
select *
from sg_picking_agg_header
where agg_no = @agg_no;

-- 聚合单详情表
select *
from sg_picking_agg_detail
where agg_no = @agg_no;

-- 聚合单映射表
select *
from sg_picking_agg_mapping
where agg_no = @agg_no;

-- 生产领料单主表
select *
from sg_production_material_header
where order_no in (select order_no
                   from sg_picking_agg_mapping
                   where agg_no = @agg_no);

-- 生产领料单详情表
select *
from sg_production_material_detail
where bill_no in (select bill_no
                  from sg_production_material_header
                  where order_no in (select order_no
                                     from sg_picking_agg_mapping
                                     where agg_no = @agg_no));

-- 绑定表
select *
from sg_production_pick_bind
where bill_no in (select bill_no
                  from sg_production_material_header
                  where order_no in (select order_no
                                     from sg_picking_agg_mapping
                                     where agg_no = @agg_no));