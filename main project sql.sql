create database project;
use project;

create table customer(
customer_id varchar(50),
customer_name varchar(50),
loyalty_tier varchar(50),
age_bracket varchar(10),
city varchar(20),
acquisition_channel varchar(50),
signup_date date,
market_opt varchar(10));

create table inventory_snapshot(
snapshot_id varchar(50) primary key,
snapshot_date date,
sku_id varchar(20),
store_id varchar(20),
stock_on_hands_units int,
stock_on_order_units int,
reorder_points_units int,
trailing_30d_units_sold int,
inventory_valuation_cost int,
inventory_valuation_retail int,

foreign key (sku_id) references products(sku_id),
foreign key(store_id)  references store_channels(store_id));

create table products(
sku_id varchar(20) primary key,
style_id varchar(20),
product_name varchar(50),
category varchar(50),
subcategory varchar(50),
gender_department varchar(20),
season_code varchar(20),
color_code varchar(20),
color_name varchar(50),
size varchar(10),
fabric_composition varchar(100),
supplier_id varchar(20),
unit_cost decimal(10,1),
rrp_gbp int,
launch_date date);

create table return_details(
return_id varchar(50) primary key,
transaction_id varchar(50),
order_id varchar(50),
sku_id varchar(20),
store_id varchar(20),
return_date date,
days_since_purchase int,
return_qty int,
refund_amount decimal(10,1),
return_season varchar(50),
item_condition varchar(100),

foreign key (sku_id) references products(sku_id),
foreign key(store_id)  references store_channels(store_id),
foreign key (transaction_id) references sales_transaction(transaction_id));

create table store_channels(
store_id varchar(20) primary key,
store_name varchar(100),
channel_type varchar(60),
store_tier varchar(50),
city varchar(60),
region varchar(70),
sq_ft int,
opened_date date);

create table sales_transaction(
transaction_id varchar(50) primary key,
order_id varchar(50),
order_date date,
store_id varchar(20),
customer_id varchar(50),
sku_id varchar(20),
quantity int,
unit_rrp int,
discount_pct int,
promo_code varchar(20),
unit_selling_price decimal(10,1),
gross_sale int,
discount_amount decimal(10,1),
net_sales  decimal(10,1),
cogs_gbp decimal(10,1),

foreign key (sku_id) references products(sku_id),
foreign key(store_id)  references store_channels(store_id));



