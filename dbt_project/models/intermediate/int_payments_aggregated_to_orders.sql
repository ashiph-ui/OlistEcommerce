WITH payments AS (
    SELECT * FROM {{ref('stg_olist__payments')}}
),

p as (
    select
    order_id,
    COUNT(payment_sequential) as payment_count,
    SUM(payment_value) as total_payment_value,
    MAX(payment_installments) as max_installments
    from payments
    group by order_id

)

select * from p