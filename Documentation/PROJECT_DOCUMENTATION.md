# Project Documentation — Supply Chain & Inventory Optimization

## 1. Executive summary

This project analyzes 180,519 order-item records from the DataCo Smart Supply Chain dataset. The workflow combines Python-based data exploration and preparation, MySQL dimensional modeling, SQL analysis, and a five-page Power BI report.

The report addresses sales performance, delivery risk, shipping performance, product/category contribution, customer and market performance, and an illustrative demand-based replenishment scenario.

## 2. Dataset scope

The source file used during development was `DataCoSupplyChainDataset.csv`. The notebook reported 180,519 rows and 53 source columns and loaded the CSV using Latin-1 encoding.

Important source attributes include order and order-item identifiers, customer and product identifiers, sales and discount values, item quantity, delivery status, late-delivery risk, shipping mode, actual/scheduled shipping days, order/shipping dates, and geographic attributes.

Direct customer details were excluded from the safe staging dataset, including email, first/last name, password, street, and ZIP/postal code. The raw data and processed extracts are not included in this public repository.

## 3. Python preparation workflow

The project notebook was used for:
1. Loading the CSV and inspecting shape, columns, types, summary statistics, missing values, and duplicates.
2. Validating order-item identifiers and selected business rules.
3. Exploring delivery status, late-risk, shipping time, and financial fields.
4. Creating a cleaned working copy.
5. Removing direct customer PII and selected redundant/unused attributes.
6. Converting order and shipping date fields to datetime.
7. Standardizing field names to lowercase snake_case.
8. Performing financial and shipping consistency checks.
9. Exporting and validating prepared data.
10. Loading a PII-reduced DataFrame into MySQL staging.

Run the original notebook in order and review each transformation before reproducing it. The notebook itself is not currently present in the connected GitHub repository.

## 4. MySQL architecture

Database: `supply_chain_analytics`

### Fact table
- `fact_supply_chain` — one row per order item, with composite key `(order_id, order_item_id)`.

### Dimensions
- `dim_customer`
- `dim_product`
- `dim_shipping`
- `dim_order_status`
- `dim_delivery_status`
- `dim_location`
- `dim_date`

### Staging and analytical views
- `stg_supply_chain`
- `vw_supply_chain_kpi`
- `vw_delivery_performance`
- `vw_product_performance`
- `vw_customer_performance`
- `vw_shipping_performance`
- `vw_market_performance`
- `vw_financial_performance`

The archive reviewed did not include the original SQL DDL/view scripts. The included SQL inventory script provides read-only commands to retrieve the exact definitions from the existing MySQL database. Do not treat reconstructed names or descriptions as a substitute for the live `SHOW CREATE` output.

## 5. Previously validated model counts

| Object | Rows |
|---|---:|
| `fact_supply_chain` | 180,519 |
| `dim_customer` | 20,652 |
| `dim_product` | 118 |
| `dim_shipping` | 4 |
| `dim_order_status` | 9 |
| `dim_delivery_status` | 4 |
| `dim_location` | 4,365 |
| `dim_date` | 1,133 |

Previously validated fact metrics:
- 180,519 fact rows
- 65,752 distinct orders
- 20,652 distinct customers
- 118 distinct products
- No duplicate composite order-item key
- Date keys checked against `dim_date`

These are recorded project results, not a new execution against the database at publication time.

## 6. KPI definitions

| KPI | Definition |
|---|---|
| Total Sales | Sum of `sales` |
| Net Sales | Sum of `order_item_total` |
| Total Orders | Distinct count of `order_id` |
| Total Customers | Distinct count of `customer_key` |
| Total Products | Distinct count of `product_key` |
| Total Order Items | Fact row count |
| Total Discount | Sum of `discount` |
| Discount % | Total Discount / Total Sales |
| Late Risk Items | Count of rows where `late_delivery_risk = 1` |
| Late Risk % | Late Risk Items / Total Order Items |
| Avg Actual Shipping Days | Average `days_for_shipping_real` |
| Avg Scheduled Shipping Days | Average `days_for_shipment_scheduled` |
| Net Sales per Order | Net Sales / Total Orders |
| Net Sales per Item | Net Sales / Total Order Items |
| Total Units Sold | Sum of `quantity` |

### Financial reconciliation

Recorded validation results:
- `SUM(sales)` = 36,784,734.31
- `SUM(discount)` = 3,730,378.40
- `SUM(order_item_total)` = 33,054,402.04
- `SUM(sales - discount)` = 33,054,355.91

The difference between `SUM(order_item_total)` and `SUM(sales - discount)` is 46.13. The dashboard's Net Sales measure intentionally uses `SUM(order_item_total)`; do not silently substitute the other calculation.

The source's `order_profit_per_order` varies within many multi-item orders and should not be summed as an order-level profit KPI without additional validation.

## 7. Dashboard pages

1. **Executive Overview:** sales, net sales, orders, customers, products, discounts, monthly trend, delivery-status mix, shipping-mode sales, and market sales.
2. **Delivery & Shipping Performance:** delivery status, actual versus scheduled shipping days, and late-risk share by shipping mode.
3. **Product & Category Analysis:** top products, category/department sales, and net sales versus discounts.
4. **Customer & Market Analysis:** top customers, market/region contribution, and customer-segment performance.
5. **Inventory Optimization Scenario:** historical unit demand, average daily demand, lead-time demand, safety stock, reorder point, and target stock level.

## 8. Recorded business findings

- Gross sales: 36.78M.
- Net sales: 33.05M.
- Distinct orders: 65,752.
- Distinct customers: 20,652.
- Late-risk order items: 98,977 (54.83%).
- First Class late-risk share: 95.32%.
- Standard Class is the largest shipping mode by order-item volume.
- Average actual shipping time: approximately 3.50 days.

Late-risk percentages are measured at the order-item level, not as a distinct-order percentage. Financial units are shown as source values; do not assign a currency symbol without confirming the dataset currency.

## 9. Inventory scenario methodology and limitations

The dataset does not contain actual stock-on-hand, supplier-specific lead times, inventory carrying costs, purchase orders, or replenishment receipts. The inventory page is a scenario model with these assumptions:
- Supplier lead time = 7 days.
- Safety-stock coverage = 3 days.
- Target inventory coverage = 14 days.
- Average daily demand denominator = 1,133 calendar days in the observed date span.

Calculations:
- Average Daily Demand = Total Units Sold / 1,133
- Lead Time Demand = Average Daily Demand × 7
- Safety Stock = Average Daily Demand × 3
- Reorder Point = Lead Time Demand + Safety Stock
- Target Stock Level = Average Daily Demand × 14

These are illustrative demand-based estimates, not actual inventory balances, verified reorder triggers, or stockout predictions. The simple method does not model demand variability, seasonality, supplier reliability, minimum order quantities, or available stock.

## 10. Reproducibility checklist

- Obtain the dataset from an authorized source and keep raw data local.
- Install dependencies from `requirements.txt`.
- Run the notebook (not currently present in this repository snapshot) in order.
- Recover exact SQL definitions from the live database using `SQL/00_database_inventory.sql`.
- Validate table counts, keys, and date coverage.
- Open the PBIX in Power BI Desktop and configure the local MySQL connection.

## 11. Privacy and limitations

Do not publish customer-level raw or processed data, credentials, local database backups, or virtual environments. The public repository should contain code, documentation, screenshots, and the PBIX only where dataset licensing and applicable privacy rules permit.
