{{ config( materialized = 'view' )}}

select 
    product_id,
    product_name,
    category,
    price_in_cents / 100.0 as price,
    cast(created_at as date) as Creation_date
 from {{ref('raw_products')}}

