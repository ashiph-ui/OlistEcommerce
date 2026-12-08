with reviews as (
    select * from analytics_staging.stg_olist__reviews
),

ranked as ( 
    select 
        order_id, 
        review_id, 
        review_title,
        review_message,
        review_score, 
        review_creation_at,
        review_answer_at,
        row_number() over (
            partition by order_id
            order by review_answer_at desc, review_id 
            ) as rn

    from reviews
    
),

deduped as (
    select
        order_id, 
        review_id, 
        review_title,
        review_message,
        review_score, 
        review_creation_at,
        review_answer_at

    from ranked
    where rn = 1
)

select * from deduped
