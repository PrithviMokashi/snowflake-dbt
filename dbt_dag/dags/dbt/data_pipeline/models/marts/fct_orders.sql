SELECT
    orders.*,
    orders_item_summary.gross_item_sales_amount,
    orders_item_summary.item_discount_amount
FROM
    {{ ref('stg_tpch_orders') }} as orders
JOIN
    {{ ref('int_order_items_summary') }} as orders_item_summary
        USING(order_key)
ORDER BY order_date