# Power BI DAX Measures Reference

Power BI fact table display name used during development: `supply_chain_analytics fact_supply_chain`.

Check exact column names in the PBIX model before pasting. The formulas below are the measures recorded during dashboard development.

```dax
Total Sales =
SUM('supply_chain_analytics fact_supply_chain'[sales])

Net Sales =
SUM('supply_chain_analytics fact_supply_chain'[order_item_total])

Total Orders =
DISTINCTCOUNT('supply_chain_analytics fact_supply_chain'[order_id])

Total Customers =
DISTINCTCOUNT('supply_chain_analytics fact_supply_chain'[customer_key])

Total Products =
DISTINCTCOUNT('supply_chain_analytics fact_supply_chain'[product_key])

Total Order Items =
COUNTROWS('supply_chain_analytics fact_supply_chain')

Total Discount =
SUM('supply_chain_analytics fact_supply_chain'[discount])

Discount % =
DIVIDE([Total Discount], [Total Sales], 0)

Late Risk Items =
CALCULATE(
    COUNTROWS('supply_chain_analytics fact_supply_chain'),
    'supply_chain_analytics fact_supply_chain'[late_delivery_risk] = 1
)

Late Risk % =
DIVIDE([Late Risk Items], [Total Order Items], 0)

Avg Actual Shipping Days =
AVERAGE('supply_chain_analytics fact_supply_chain'[days_for_shipping_real])

Avg Scheduled Shipping Days =
AVERAGE('supply_chain_analytics fact_supply_chain'[days_for_shipment_scheduled])

Net Sales per Order =
DIVIDE([Net Sales], [Total Orders], 0)

Net Sales per Item =
DIVIDE([Net Sales], [Total Order Items], 0)

Total Units Sold =
SUM('supply_chain_analytics fact_supply_chain'[quantity])

Average Daily Demand =
DIVIDE([Total Units Sold], 1133, 0)

Lead Time Demand =
[Average Daily Demand] * 7

Safety Stock =
[Average Daily Demand] * 3

Reorder Point =
[Lead Time Demand] + [Safety Stock]

Target Stock Level =
[Average Daily Demand] * 14
```

## Formatting

- Format `Discount %` and `Late Risk %` as Percentage. Do not multiply the ratios by 100.
- Format counts and units as whole numbers.
- Use two decimal places for averages and demand-planning quantities where appropriate.
- Confirm dataset currency before applying a currency symbol to sales measures.

## Scenario assumptions

The constants 1,133, 7, 3, and 14 represent the historical date-span denominator and the explicit inventory scenario assumptions. If the date span or scenario settings change, update both the measures and the explanatory report text.
