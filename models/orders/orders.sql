{{  
    config(
        materialized ='table'
        )
        }}

WITH source_orders AS (

    SELECT
        order_id,
        customer_id,
        order_date,
        order_status,
        payment_method,
        order_amount,
        city
    FROM dbt_cloud.raw_schema.orders

),

transformed_orders AS (

    SELECT
        order_id,
        customer_id,

        -- Dates
        order_date,
        EXTRACT(YEAR  FROM order_date) AS order_year,
        EXTRACT(MONTH FROM order_date) AS order_month,
        EXTRACT(DAY   FROM order_date) AS order_day,

        -- Status normalization
        UPPER(order_status) AS order_status,
        CASE 
            WHEN order_status = 'DELIVERED' THEN 1 
            ELSE 0 
        END AS is_delivered,

        CASE 
            WHEN order_status = 'CANCELLED' THEN 1 
            ELSE 0 
        END AS is_cancelled,

        CASE 
            WHEN order_status = 'RETURNED' THEN 1 
            ELSE 0 
        END AS is_returned,

        -- Payment
        UPPER(payment_method) AS payment_method,

        -- Amounts
        order_amount,
        CASE 
            WHEN order_status = 'DELIVERED' THEN order_amount
            ELSE 0
        END AS net_sales_amount,

        -- Geography
        INITCAP(city) AS city

    FROM source_orders

)

SELECT * FROM transformed_orders
