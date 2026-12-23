# Supply Chain & Inventory Optimization Dashboard

## Project Overview

An end-to-end Supply Chain Analytics and Inventory Optimization project developed using Python, MySQL, and Power BI.

The project analyzes supply chain operations, delivery performance, product demand, customer behavior, sales, and replenishment planning to identify operational inefficiencies and support data-driven business decisions.

**Tools & Technologies:** Python | Pandas | MySQL | SQL | Power BI | DAX | GitHub

## Business Objectives

- Analyze overall supply chain sales and order performance.
- Identify late delivery risks and shipping inefficiencies.
- Evaluate product and category sales performance.
- Understand customer and regional market performance.
- Develop a demand-based inventory replenishment planning scenario.

## Dataset

The project uses the DataCo Smart Supply Chain dataset.

- Original records: 180,519 order-item records.
- Unique orders: 65,752.
- Unique customers: 20,652.
- Unique products: 118.

Sensitive customer information was excluded during data preparation.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning and validation |
| Pandas | Data processing |
| MySQL | Data storage and dimensional modeling |
| SQL | Data transformation and analysis |
| Power BI | Interactive dashboards |
| DAX | Business metrics and KPIs |
| GitHub | Version control and documentation |

## Data Architecture

The project uses a dimensional star-schema approach.

**Fact table**
- fact_supply_chain

**Dimension tables**
- dim_customer
- dim_product
- dim_shipping
- dim_order_status
- dim_delivery_status
- dim_location
- dim_date

## Power BI Dashboard Pages

### 1. Executive Overview
- Total Sales and Net Sales
- Orders and Customers
- Discount analysis
- Monthly sales trends
- Delivery status distribution
- Sales by shipping mode and market

### 2. Delivery & Shipping Performance
- Late delivery risk
- Average actual versus scheduled shipping days
- Delivery status analysis
- Shipping mode performance

### 3. Product & Category Analysis
- Top 10 products by sales
- Category and department performance
- Net sales versus discounts

### 4. Customer & Market Analysis
- Top customers
- Sales by market and region
- Customer segment analysis

### 5. Inventory Optimization Scenario
- Historical unit demand
- Average daily demand
- Lead-time demand
- Safety stock
- Reorder point
- Target stock level
- Top products by demand

## Key Business Findings

- Total gross sales: 36.78 million.
- Total net sales: 33.05 million.
- Total orders: 65,752.
- Total customers: 20,652.
- Late delivery risk: 54.83% of order items.
- First Class shipping has the highest late-risk percentage at 95.32%.
- Standard Class accounts for the largest shipping volume.

## Inventory Planning Methodology

The source dataset does not contain actual warehouse stock-on-hand or supplier lead-time records. Therefore, the inventory page is an assumption-based planning scenario.

Planning assumptions:

- Supplier lead time: 7 days.
- Safety stock coverage: 3 days.
- Target inventory coverage: 14 days.

Calculations:

- Average Daily Demand = Total Units Sold / 1,133 historical calendar days.
- Lead Time Demand = Average Daily Demand × 7.
- Safety Stock = Average Daily Demand × 3.
- Reorder Point = Lead Time Demand + Safety Stock.
- Target Stock Level = Average Daily Demand × 14.

These calculations demonstrate a demand-based replenishment approach and should not be interpreted as actual inventory levels or verified stockout predictions.

## Project Limitations

- Actual inventory quantities are unavailable.
- Supplier lead times are assumed.
- Inventory holding costs and procurement costs are unavailable.
- Late delivery risk is measured at the order-item level.
- Profitability metrics require further validation before being used as financial KPIs.

## Skills Demonstrated

- Data cleaning and quality validation
- Python-based data preparation
- MySQL database design
- Star-schema dimensional modeling
- SQL joins, aggregations and analytical views
- Power BI data modeling
- DAX measure development
- Interactive dashboard development
- Business insight generation
- Inventory replenishment concepts

## Author

**Shubham Kamble**

Aspiring Data Analyst

Technologies: Python | SQL | MySQL | Power BI

---

*This project was developed for portfolio and educational purposes.*

## Dashboard Previews

### 1. Executive Overview
![Executive Overview](Screenshots/01_executive_overview.png)

### 2. Delivery & Shipping Performance
![Delivery Performance](Screenshots/02_delivery_performance.png)

### 3. Product & Category Analysis
![Product Analysis](Screenshots/03_product_analysis.png)

### 4. Customer & Market Analysis
![Customer & Market](Screenshots/04_customer_market.png)

### 5. Inventory Optimization Scenario
![Inventory Optimization](Screenshots/05_inventory_optimization.png)
