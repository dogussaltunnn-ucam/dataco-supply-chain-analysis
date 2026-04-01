SELECT *
FROM DataCoSupplyChainDataset
LIMIT 10;
PRAGMA table_info("DataCoSupplyChainDataset");
SELECT COUNT(*) AS total_rows
FROM "DataCoSupplyChainDataset";
SELECT
    "Late_delivery_risk",
    COUNT(*) AS total_orders,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM "DataCoSupplyChainDataset"), 2) AS pct_of_orders
FROM "DataCoSupplyChainDataset"
GROUP BY "Late_delivery_risk";
SELECT
    ROUND(AVG("Days for shipping (real)"), 2) AS avg_real_shipping_days,
    ROUND(AVG("Days for shipment (scheduled)"), 2) AS avg_scheduled_shipping_days,
    ROUND(AVG("Days for shipping (real)") - AVG("Days for shipment (scheduled)"), 2) AS avg_delay_gap
FROM "DataCoSupplyChainDataset";
SELECT
    "Delivery Status",
    COUNT(*) AS total_orders
FROM "DataCoSupplyChainDataset"
GROUP BY "Delivery Status"
ORDER BY total_orders DESC;
SELECT
    "Category Name",
    COUNT(*) AS total_orders,
    ROUND(SUM("Sales per customer"), 2) AS total_sales,
    ROUND(AVG("Sales per customer"), 2) AS avg_sales_per_customer
FROM "DataCoSupplyChainDataset"
GROUP BY "Category Name"
ORDER BY total_sales DESC;
SELECT
    "Category Name",
    COUNT(*) AS total_orders,
    ROUND(SUM("Benefit per order"), 2) AS total_benefit,
    ROUND(AVG("Benefit per order"), 2) AS avg_benefit_per_order
FROM "DataCoSupplyChainDataset"
GROUP BY "Category Name"
ORDER BY total_benefit DESC;
SELECT
    "Category Name",
    COUNT(*) AS total_orders,
    ROUND(SUM("Benefit per order"), 2) AS total_benefit,
    ROUND(AVG("Benefit per order"), 2) AS avg_benefit_per_order
FROM "DataCoSupplyChainDataset"
GROUP BY "Category Name"
HAVING SUM("Benefit per order") < 0
ORDER BY total_benefit ASC;
SELECT
    "Type",
    COUNT(*) AS total_orders,
    ROUND(SUM("Sales per customer"), 2) AS total_sales,
    ROUND(AVG("Sales per customer"), 2) AS avg_sales_per_customer
FROM "DataCoSupplyChainDataset"
GROUP BY "Type"
ORDER BY total_orders DESC;
SELECT
    "Category Name",
    COUNT(*) AS total_orders,
    SUM("Late_delivery_risk") AS late_risk_orders,
    ROUND(100.0 * SUM("Late_delivery_risk") / COUNT(*), 2) AS late_risk_rate_pct
FROM "DataCoSupplyChainDataset"
GROUP BY "Category Name"
ORDER BY late_risk_rate_pct DESC;
SELECT
    "Category Name",
    "Delivery Status",
    COUNT(*) AS total_orders
FROM "DataCoSupplyChainDataset"
GROUP BY "Category Name", "Delivery Status"
ORDER BY "Category Name", total_orders DESC;
SELECT
    "Customer Country",
    COUNT(*) AS total_orders,
    ROUND(SUM("Sales per customer"), 2) AS total_sales
FROM "DataCoSupplyChainDataset"
GROUP BY "Customer Country"
ORDER BY total_sales DESC
LIMIT 15;
SELECT
    "Type",
    COUNT(*) AS total_orders,
    SUM("Late_delivery_risk") AS late_risk_orders,
    ROUND(100.0 * SUM("Late_delivery_risk") / COUNT(*), 2) AS late_risk_rate_pct
FROM "DataCoSupplyChainDataset"
GROUP BY "Type"
ORDER BY late_risk_rate_pct DESC;
SELECT
    "Category Name",
    COUNT(*) AS total_orders,
    SUM("Late_delivery_risk") AS late_risk_orders,
    ROUND(100.0 * SUM("Late_delivery_risk") / COUNT(*), 2) AS late_risk_rate_pct
FROM "DataCoSupplyChainDataset"
GROUP BY "Category Name"
HAVING COUNT(*) >= 1000
ORDER BY late_risk_rate_pct DESC;
SELECT
    "Category Name",
    COUNT(*) AS total_orders,
    ROUND(SUM("Sales per customer"), 2) AS total_sales,
    ROUND(SUM("Benefit per order"), 2) AS total_benefit,
    ROUND(100.0 * SUM("Late_delivery_risk") / COUNT(*), 2) AS late_risk_rate_pct
FROM "DataCoSupplyChainDataset"
GROUP BY "Category Name"
HAVING COUNT(*) >= 1000
ORDER BY total_sales DESC;
SELECT
    "Delivery Status",
    COUNT(*) AS total_orders,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM "DataCoSupplyChainDataset"), 2) AS pct_of_orders
FROM "DataCoSupplyChainDataset"
GROUP BY "Delivery Status"
ORDER BY total_orders DESC;