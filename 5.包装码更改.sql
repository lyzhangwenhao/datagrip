set @container = '1403000012_A04_20260602_MS01000071_20_LB20260602004009';

-- 包装
select * from sg_packaging_registry
where container = @container;

-- 托盘
select * from sg_pallet_receiving_record
where container = @container;

-- 库存
select * from sg_stock
where container = @container;

set @new_container = '1403000012_A04_20260602_MS01000071_20_LB202606020048009';

-- 包装（目标）
select * from sg_packaging_registry
where container = @new_container;

-- 托盘（目标）
select * from sg_pallet_receiving_record
where container = @new_container;

-- 库存（目标）
select * from sg_stock
where container = @new_container;