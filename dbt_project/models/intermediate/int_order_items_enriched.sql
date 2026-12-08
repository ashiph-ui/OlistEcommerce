WITH

items AS (
    SELECT * FROM {{ref('stg_olist__items')}}
),

products AS (
    SELECT * FROM {{ref('stg_olist__products')}}
),

sellers AS (
    SELECT * FROM {{ref('stg_olist__sellers')}}
),

categories AS (
    SELECT * FROM {{ref('stg_olist__category')}}
),


finalJoin AS (
    SELECT
        -- ids
        items.order_id,
        items.order_item_id,
        items.product_id,
        items.seller_id,

        -- item facts
        items.price,
        items.freight_value,
        items.shipping_limit_at,

        -- product attributes
        products.product_category,
        categories.product_category_english,
        products.product_weight_g,
        products.product_length_cm,
        products.product_height_cm,
        products.product_width_cm,

        -- seller attributes
        sellers.seller_zip,
        sellers.seller_city,
        sellers.seller_state

     FROM items
     LEFT JOIN products ON items.product_id = products.product_id
     LEFT JOIN sellers ON items.seller_id = sellers.seller_id
     LEFT JOIN categories ON products.product_category = categories.product_category

    )

SELECT * FROM finalJoin