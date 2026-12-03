{{ config(materialized='view') }}

select
    payment_id,
    order_id,
    payment_method,
    amount_in_cents / 100.0 as amount,
    cast(payment_date as date) as payment_date,
    nullif(lower(trim(status)), 'null') as status
from {{ ref('raw_payments') }}

