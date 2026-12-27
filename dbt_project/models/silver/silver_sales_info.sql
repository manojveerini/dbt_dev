with bronze_sales as (
    select sales_id,product_sk,{{macro_1('unit_price','quantity')}} as customer_product_key,customer_sk,gross_amount,payment_method from {{ ref('bronze_sales') }}

),

products as (
    select product_sk,category from {{ ref('bronze_dim_product') }}

),

customer as (
    select customer_sk,gender from {{ ref('bronze_dim_customer') }}
),
joined_query as (

select b.sales_id,b.customer_product_key,b.product_sk,b.customer_sk,b.gross_amount,b.payment_method,p.category,c.gender from bronze_sales b
join products p on b.product_sk = p.product_sk
join customer c on b.customer_sk = c.customer_sk
)

select category,gender,sum(gross_amount) as total_sales from joined_query
group by category,gender order by total_sales desc