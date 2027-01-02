CREATE DATABASE card_abandonment_analysis;
use card_abandonment_analysis;

Select count(*) as total_records
from shopping_sessions;

select * from shopping_sessions;

-- 1. PURCHASE COMPLETED ANALYSIS

select 
      purchase_completed,
      count(*) as total_sessions
      from shopping_sessions
      group by purchase_completed;
      
      
      select add_to_cart,
      count(*) as total_sessions
      from shopping_sessions
      group by  add_to_cart;
      
      select checkout_started,
      count(*) as total_sessions
      from shopping_sessions
      group by  checkout_started;
      
      select payment_status,
      count(*) as total_sessions
      from shopping_sessions
      group by  payment_status;


SELECT product_category,
COUNT(*) AS abandoned_sessions
FROM shopping_sessions
WHERE purchase_completed = 'No'
AND add_to_cart = 'Yes'
GROUP BY product_category
ORDER BY abandoned_sessions DESC;


-- 5. PRODUCT CATEGORY ANALYSIS

SELECT
    product_category,
    COUNT(*) AS total_cart_sessions,
    SUM(
        CASE
            WHEN purchase_completed = 'No' THEN 1
            ELSE 0
        END
    ) AS abandoned_sessions,
    ROUND(
        SUM(
            CASE
                WHEN purchase_completed = 'No' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate
FROM shopping_sessions
WHERE add_to_cart = 'Yes'
GROUP BY product_category
ORDER BY abandonment_rate DESC;


-- 3. DEVICE ABANDONMENT ANALYSIS

SELECT
    device,
    COUNT(*) AS total_cart_sessions,
    SUM( CASE
            WHEN purchase_completed = 'No' THEN 1
            ELSE 0
        END
    ) AS abandoned_sessions,
    ROUND(
        SUM(
            CASE
                WHEN purchase_completed = 'No' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate
FROM shopping_sessions
WHERE add_to_cart = 'Yes'
GROUP BY device
ORDER BY abandonment_rate DESC;


-- 4. TRAFFIC SOURCE ANALYSIS

SELECT
    traffic_source,
    COUNT(*) AS total_cart_sessions,
    SUM(
        CASE
            WHEN purchase_completed = 'No' THEN 1
            ELSE 0
        END
    ) AS abandoned_sessions,
    ROUND(
        SUM(
            CASE
                WHEN purchase_completed = 'No' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate
FROM shopping_sessions
WHERE add_to_cart = 'Yes'
GROUP BY traffic_source
ORDER BY abandonment_rate DESC;

-- 7. DISCOUNT & PURCHASE CONVERSION ANALYSIS


SELECT
    discount_applied,
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN purchase_completed = 'Yes'
        THEN 1 ELSE 0 END
    ) AS completed_purchases,
    ROUND(
        SUM(
            CASE WHEN purchase_completed = 'Yes'
            THEN 1 ELSE 0 END
        ) * 100.0 / COUNT(*), 2
    ) AS conversion_rate
FROM shopping_sessions
GROUP BY discount_applied
ORDER BY discount_applied;
-- 8. SHIPPING FEE ANALYSIS

SELECT
    shipping_fee,
    COUNT(*) AS total_cart_sessions,
    SUM( CASE WHEN purchase_completed = 'No'
        THEN 1 ELSE 0 END ) AS abandoned_sessions,
    ROUND( SUM(
            CASE WHEN purchase_completed = 'No'
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS abandonment_rate
FROM shopping_sessions
WHERE add_to_cart = 'Yes'
GROUP BY shipping_fee
ORDER BY shipping_fee;

-- 2. CART ABANDONMENT ANALYSIS

SELECT
    COUNT(*) AS total_cart_sessions,
    SUM(
        CASE WHEN purchase_completed = 'No'
        THEN 1 ELSE 0 END
    ) AS abandoned_carts,
    ROUND(
        SUM(
            CASE WHEN purchase_completed = 'No'
            THEN 1 ELSE 0 END
        ) * 100.0 / COUNT(*), 2
    ) AS abandonment_rate
FROM shopping_sessions
WHERE add_to_cart = 'Yes';

-- 6. ABONDONMENT REASON ANALYSIS

SELECT
    abandonment_reason,
    COUNT(*) AS abandoned_sessions
FROM shopping_sessions
WHERE add_to_cart = 'Yes'
AND purchase_completed = 'No'
GROUP BY abandonment_reason
ORDER BY abandoned_sessions DESC;
