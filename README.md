# Supply Chain & Inventory Optimization Dashboard

An end-to-end supply chain analytics portfolio project built with **Python, MySQL, SQL, and Power BI**. The analysis covers sales, order-item delivery risk, shipping performance, product demand, customer segments, and regional markets. It also demonstrates an assumption-based replenishment planning scenario.

## Dashboard previews

### 1. Executive Overview
![Executive Overview](01_executive_overview.png)

### 2. Delivery & Shipping Performance
![Delivery & Shipping](02_delivery_shipping.png)

### 3. Product & Category Analysis
![Product & Category](03_product_category.png)

### 4. Customer & Market Analysis
![Customer & Market](04_customer_market.png)

### 5. Inventory Optimization Scenario
![Inventory Planning](05_inventory_planning.png)

## Project snapshot

| Metric | Result |
|---|---:|
| Source order-item records | 180,519 |
| Distinct orders | 65,752 |
| Distinct customers | 20,652 |
| Distinct products | 118 |
| Gross sales | 36.78M |
| Net sales (sum of order_item_total) | 33.05M |
| Late-risk order items | 98,977 (54.83%) |
| First Class late-risk share | 95.32% |

*Financial values are presented in the source dataset's units. Confirm the dataset's currency metadata before assigning a currency symbol.*

## Business objectives

- Monitor sales, order, and customer performance.
- Identify delivery-risk patterns and compare shipping modes.
- Evaluate product, category, and department performance.
- Compare customer segments, markets, and regions.
- Demonstrate a transparent demand-based replenishment planning method.

## Technology stack

- **Python / Pandas / NumPy:** data exploration, cleaning, and validation
- **MySQL:** relational storage and dimensional modeling
- **SQL:** joins, aggregations, validation, and analytical views
- **Power BI / DAX:** semantic model, KPIs, and interactive dashboards
- **GitHub:** version control and project documentation

## Data model

The MySQL database is named `supply_chain_analytics`.

**Fact table**
- `fact_supply_chain` — order-item grain; composite business key `(order_id, order_item_id)`

**Dimension tables**
- `dim_customer`
- `dim_product`
- `dim_shipping`
- `dim_order_status`
- `dim_delivery_status`
- `dim_location`
- `dim_date`

The project also used a staging table (`stg_supply_chain`) and analytical views for KPI, delivery, product, customer, shipping, market, and financial analysis. See [Project Documentation](Documentation/PROJECT_DOCUMENTATION.md).

## Key findings

- 54.83% of order-item rows are flagged with late-delivery risk.
- First Class has the highest late-risk share among shipping modes (95.32%).
- Standard Class has the largest order-item volume.
- Average actual shipping time is approximately 3.50 days.
- The inventory page is a scenario based on historical demand and explicit assumptions; it is not a view of actual warehouse stock.

## Inventory planning scenario — assumptions

The source data does not include actual stock-on-hand, supplier-specific lead times, reorder points, carrying costs, or procurement costs. The inventory page therefore uses the following illustrative assumptions:

- Supplier lead time: **7 days**
- Safety-stock coverage: **3 days**
- Target inventory coverage: **14 days**
- Historical date denominator: **1,133 calendar days**

Calculations:
- Average Daily Demand = Total Units Sold / 1,133
- Lead Time Demand = Average Daily Demand × 7
- Safety Stock = Average Daily Demand × 3
- Reorder Point = Lead Time Demand + Safety Stock
- Target Stock Level = Average Daily Demand × 14

These are demand-based estimates, not actual stock levels, verified reorder triggers, or measured stockout predictions. The simple model does not account for demand variability, seasonality, supplier reliability, minimum order quantities, or existing available stock.

## Repository contents

- `Supply_Chain_Inventory_Optimization.pbix` — Power BI report
- `01_*.png` through `05_*.png` — dashboard screenshots
- `Documentation/PROJECT_DOCUMENTATION.md` — project workflow, model, KPI definitions, findings, and limitations
- `Documentation/DAX_MEASURES.md` — core DAX measures
- `SQL/00_database_inventory.sql` — read-only commands to inspect and recover the live database definitions
- `SQL/README.md` — guidance for recovering the original SQL DDL and view definitions
- `requirements.txt` — Python dependencies
- `.gitignore` — excludes local environments, secrets, and data extracts

## Reproducing the project

1. Obtain the DataCo Smart Supply Chain dataset from an authorized source. Check its license/terms before redistribution.
2. Place the CSV at `Data/raw/DataCoSupplyChainDataset.csv` locally. The raw data is intentionally not committed.
3. Create a Python virtual environment and install dependencies with `pip install -r requirements.txt`.
4. Run the project notebook from top to bottom (the notebook is not currently included in this repository snapshot).
5. Create or inspect the MySQL dimensional model. The original SQL DDL scripts were not present in the archive reviewed; follow [SQL recovery instructions](SQL/README.md) to export the exact definitions from the existing database.
6. Open the PBIX in Power BI Desktop and configure the MySQL connection for your machine.

## Privacy and repository hygiene

Customer email, names, password, street, and ZIP/postal-code fields were excluded from the safe staging dataset during preparation. Do not commit credentials, `.env` files, database dumps containing personal information, virtual environments, or raw/processed customer-level extracts.

## Author

**Shubham Kamble**  
Aspiring Data Analyst  
**Python | SQL | MySQL | Power BI | DAX | Data Modeling**
