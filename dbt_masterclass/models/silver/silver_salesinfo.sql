WITH sales AS 
(

    SELECT
        sales_id,
        gross_amount,
        payment_method
    FROM
        {{ ref('bronze_sales') }}

),
products AS 
(

    SELECT
        product_sk,
        category
    FROM
        {{ ref('bronze_product') }}

),
customer AS
(

    SELECT
        customer_sk,
        gender
    FROM
        {{ ref('bronze_customer') }}

),
joined_query AS 
(
SELECT
    sales.sales_id,
    sales.gross_amount,
    sales.payment_method,
    products.category,
    customer.gender
FROM
    sales
LEFT JOIN
    products
ON
    sales.sales_id = products.product_sk
LEFT JOIN
    customer
ON
    sales.sales_id = customer.customer_sk
)
SELECT
    category,
    gender,
    SUM(gross_amount) AS total_sales 
FROM 
    joined_query
GROUP BY
    category,
    gender
ORDER BY 
    total_sales
DESC