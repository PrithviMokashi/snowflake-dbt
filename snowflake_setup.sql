use role accountadmin;

create warehouse if not exists dbt_snow_warehouse with warehouse_size='x-small';
create database if not exists dbt_snow_database;
create role if not exists dbt_snow_role;

show grants on warehouse dbt_snow_warehouse;
show grants on database dbt_snow_database;

grant usage on warehouse dbt_snow_warehouse to  role dbt_snow_role;
grant role dbt_snow_role to user psmokashi;
grant all on database dbt_snow_database to role dbt_snow_role;

use role dbt_snow_role;

create schema dbt_snow_database.dbt_snow_schema;

-- Clean up
use role accountadmin;

drop warehouse if exists dbt_snow_warehouse;
drop database if exists dbt_snow_database;
drop role if exists dbt_snow_role;