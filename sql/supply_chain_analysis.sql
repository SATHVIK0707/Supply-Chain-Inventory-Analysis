CREATE DATABASE supply_chain_analysis;

USE supply_chain_analysis;

SELECT DATABASE();

SELECT USER(), CURRENT_USER();


USE supply_chain_analysis;

SELECT COUNT(*) AS total_records
FROM supply_chain;

SELECT *
FROM supply_chain
LIMIT 5;


SELECT
    product_type,
    ROUND(SUM(revenue_generated), 2) AS total_revenue,
    ROUND(SUM(costs), 2) AS total_cost,
    ROUND(SUM(revenue_generated - costs), 2) AS estimated_profit,
    ROUND(
        SUM(revenue_generated - costs)
        / SUM(revenue_generated) * 100,
        2
    ) AS profit_margin_percentage
FROM supply_chain
GROUP BY product_type
ORDER BY estimated_profit DESC;


SELECT
    sku,
    product_type,
    stock_levels,
    ROUND(number_of_products_sold / 30, 2) AS daily_demand,
    lead_times,
    ROUND(
        stock_levels / (number_of_products_sold / 30),
        2
    ) AS days_of_stock,
    CASE
        WHEN stock_levels / (number_of_products_sold / 30) < lead_times
        THEN 'Stock-out Risk'
        ELSE 'Sufficient Stock'
    END AS inventory_status
FROM supply_chain
WHERE number_of_products_sold > 0
ORDER BY days_of_stock ASC;


SELECT
    inventory_status,
    COUNT(*) AS total_skus,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM supply_chain),
        2
    ) AS percentage
FROM (
    SELECT
        CASE
            WHEN stock_levels / (number_of_products_sold / 30) < lead_times
            THEN 'Stock-out Risk'
            ELSE 'Sufficient Stock'
        END AS inventory_status
    FROM supply_chain
    WHERE number_of_products_sold > 0
) AS inventory_summary
GROUP BY inventory_status;

SELECT
    supplier_name,
    COUNT(*) AS total_skus,
    ROUND(AVG(lead_times), 2) AS average_lead_time,
    ROUND(AVG(defect_rates), 2) AS average_defect_rate,
    SUM(
        CASE
            WHEN inspection_results = 'Fail' THEN 1
            ELSE 0
        END
    ) AS failed_inspections,
    ROUND(
        SUM(
            CASE
                WHEN inspection_results = 'Fail' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS failure_rate
FROM supply_chain
GROUP BY supplier_name
ORDER BY failure_rate DESC;



SELECT
    shipping_carriers,
    COUNT(*) AS total_shipments,
    ROUND(AVG(shipping_costs), 2) AS average_shipping_cost,
    ROUND(AVG(shipping_times), 2) AS average_shipping_time
FROM supply_chain
GROUP BY shipping_carriers
ORDER BY average_shipping_time ASC;


SELECT
    transportation_modes,
    COUNT(*) AS total_shipments,
    ROUND(AVG(shipping_costs), 2) AS average_shipping_cost,
    ROUND(AVG(shipping_times), 2) AS average_shipping_time
FROM supply_chain
GROUP BY transportation_modes
ORDER BY average_shipping_cost ASC;

SELECT
    routes,
    COUNT(*) AS total_shipments,
    ROUND(AVG(shipping_costs), 2) AS average_shipping_cost,
    ROUND(AVG(shipping_times), 2) AS average_shipping_time
FROM supply_chain
GROUP BY routes
ORDER BY average_shipping_cost ASC;

CREATE OR REPLACE VIEW inventory_risk_view AS
SELECT
    sku,
    product_type,
    stock_levels,
    number_of_products_sold,
    lead_times,
    ROUND(number_of_products_sold / 30, 2) AS daily_demand,
    ROUND(
        stock_levels / (number_of_products_sold / 30),
        2
    ) AS days_of_stock,
    CASE
        WHEN stock_levels / (number_of_products_sold / 30) < lead_times
        THEN 'Stock-out Risk'
        ELSE 'Sufficient Stock'
    END AS inventory_status
FROM supply_chain
WHERE number_of_products_sold > 0;

SELECT * FROM inventory_risk_view;

CREATE OR REPLACE VIEW supplier_performance_view AS
SELECT
    supplier_name,
    COUNT(*) AS total_skus,
    ROUND(AVG(lead_times), 2) AS average_lead_time,
    ROUND(AVG(defect_rates), 2) AS average_defect_rate,
    SUM(
        CASE
            WHEN inspection_results = 'Fail' THEN 1
            ELSE 0
        END
    ) AS failed_inspections,
    ROUND(
        SUM(
            CASE
                WHEN inspection_results = 'Fail' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS failure_rate
FROM supply_chain
GROUP BY supplier_name;


SELECT *
FROM supplier_performance_view
ORDER BY failure_rate DESC;


CREATE OR REPLACE VIEW shipping_performance_view AS

SELECT
    'Carrier' AS analysis_type,
    shipping_carriers AS category,
    COUNT(*) AS total_shipments,
    ROUND(AVG(shipping_costs), 2) AS average_shipping_cost,
    ROUND(AVG(shipping_times), 2) AS average_shipping_time
FROM supply_chain
GROUP BY shipping_carriers

UNION ALL

SELECT
    'Transportation Mode',
    transportation_modes,
    COUNT(*),
    ROUND(AVG(shipping_costs), 2),
    ROUND(AVG(shipping_times), 2)
FROM supply_chain
GROUP BY transportation_modes

UNION ALL

SELECT
    'Route',
    routes,
    COUNT(*),
    ROUND(AVG(shipping_costs), 2),
    ROUND(AVG(shipping_times), 2)
FROM supply_chain
GROUP BY routes;


SELECT *
FROM shipping_performance_view
ORDER BY analysis_type, average_shipping_cost;