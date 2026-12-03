-- QUERY_01
SELECT order_id, traffic_density, multiple_deliveries, time_taken_min
FROM delivery_orders
ORDER BY time_taken_min DESC
LIMIT 10;

-- QUERY_02
SELECT order_id, traffic_density, multiple_deliveries, time_taken_min
FROM delivery_orders
WHERE (traffic_density = 'High' OR traffic_density = 'Jam')
  AND multiple_deliveries >= 2
ORDER BY time_taken_min DESC;

-- QUERY_03
SELECT order_id, traffic_density, time_taken_min
FROM delivery_orders
WHERE traffic_density IN ('High', 'Jam')
ORDER BY time_taken_min DESC
LIMIT 20;

-- QUERY_04
SELECT order_id, city, time_taken_min
FROM delivery_orders
WHERE time_taken_min BETWEEN 10 AND 20
ORDER BY time_taken_min;

-- QUERY_05
SELECT partner_id, delivery_person_age, delivery_person_rating
FROM delivery_partners
WHERE partner_id LIKE '%DEL%'
ORDER BY partner_id
LIMIT 15;

-- QUERY_06
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN weather_conditions IS NULL THEN 1 ELSE 0 END) AS missing_weather,
    SUM(CASE WHEN traffic_density IS NULL THEN 1 ELSE 0 END) AS missing_traffic,
    SUM(CASE WHEN multiple_deliveries IS NULL THEN 1 ELSE 0 END) AS missing_multiple_deliveries,
    SUM(CASE WHEN festival IS NULL THEN 1 ELSE 0 END) AS missing_festival,
    COALESCE(SUM(CASE WHEN weather_conditions IS NULL THEN 1 ELSE 0 END), 0) AS missing_weather_coalesced
FROM delivery_orders;

-- QUERY_06B
SELECT order_id, weather_conditions, traffic_density
FROM delivery_orders
WHERE weather_conditions IS NULL
LIMIT 15;

-- QUERY_07
SELECT
    COALESCE(traffic_density, 'Unknown') AS traffic_group,
    COUNT(*) AS order_count,
    ROUND(AVG(time_taken_min), 2) AS average_delivery_time,
    MIN(time_taken_min) AS minimum_delivery_time,
    MAX(time_taken_min) AS maximum_delivery_time,
    SUM(time_taken_min) AS total_delivery_minutes
FROM delivery_orders
GROUP BY COALESCE(traffic_density, 'Unknown')
ORDER BY average_delivery_time DESC;

-- QUERY_08
SELECT
    multiple_deliveries,
    COUNT(*) AS order_count,
    ROUND(AVG(time_taken_min), 2) AS average_delivery_time
FROM delivery_orders
WHERE multiple_deliveries IS NOT NULL
GROUP BY multiple_deliveries
HAVING COUNT(*) >= 100
ORDER BY multiple_deliveries;

-- QUERY_09
SELECT
    o.order_id,
    o.traffic_density,
    o.multiple_deliveries,
    o.time_taken_min,
    p.delivery_person_age,
    p.delivery_person_rating
FROM delivery_orders AS o
INNER JOIN delivery_partners AS p
    ON o.partner_id = p.partner_id
ORDER BY o.time_taken_min DESC
LIMIT 20;

-- QUERY_10
SELECT
    p.partner_id,
    p.delivery_person_age,
    p.delivery_person_rating,
    COUNT(o.order_id) AS orders_handled,
    ROUND(AVG(o.time_taken_min), 2) AS average_delivery_time
FROM delivery_partners AS p
LEFT JOIN delivery_orders AS o
    ON p.partner_id = o.partner_id
GROUP BY p.partner_id, p.delivery_person_age, p.delivery_person_rating
ORDER BY orders_handled DESC
LIMIT 20;

-- QUERY_11
SELECT
    CASE
        WHEN time_taken_min < 20 THEN 'Under 20 minutes'
        WHEN time_taken_min BETWEEN 20 AND 35 THEN '20 to 35 minutes'
        ELSE 'Above 35 minutes'
    END AS delivery_time_band,
    COUNT(*) AS order_count,
    ROUND(AVG(time_taken_min), 2) AS average_time
FROM delivery_orders
GROUP BY delivery_time_band
ORDER BY average_time;

-- QUERY_12
SELECT
    COALESCE(city, 'Unknown') AS city_group,
    COALESCE(traffic_density, 'Unknown') AS traffic_group,
    COUNT(*) AS order_count,
    ROUND(AVG(time_taken_min), 2) AS average_delivery_time
FROM delivery_orders
GROUP BY COALESCE(city, 'Unknown'), COALESCE(traffic_density, 'Unknown')
HAVING COUNT(*) >= 30
ORDER BY average_delivery_time DESC;

-- QUERY_13
SELECT
    COALESCE(traffic_density, 'Unknown') AS traffic_group,
    multiple_deliveries,
    COUNT(*) AS order_count,
    ROUND(AVG(time_taken_min), 2) AS average_delivery_time,
    MIN(time_taken_min) AS minimum_delivery_time,
    MAX(time_taken_min) AS maximum_delivery_time
FROM delivery_orders
WHERE multiple_deliveries IS NOT NULL
GROUP BY COALESCE(traffic_density, 'Unknown'), multiple_deliveries
HAVING COUNT(*) >= 30
ORDER BY traffic_group, multiple_deliveries;

-- QUERY_FOR_PYTHON
SELECT
    COALESCE(traffic_density, 'Unknown') AS traffic_group,
    multiple_deliveries,
    COUNT(*) AS order_count,
    AVG(time_taken_min) AS average_delivery_time
FROM delivery_orders
WHERE multiple_deliveries IS NOT NULL
GROUP BY COALESCE(traffic_density, 'Unknown'), multiple_deliveries
HAVING COUNT(*) >= 30
ORDER BY traffic_group, multiple_deliveries;

