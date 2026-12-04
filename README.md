# Supply Chain & Inventory Operations Analysis

An end-to-end analytics project exploring inventory risk, supplier quality, logistics performance, and estimated profitability for a fashion and beauty supply chain.

## Project Overview

This project analyses a supply chain dataset containing 100 SKUs across cosmetics, haircare, and skincare. It addresses four business questions:

1. Which SKUs may run out of stock before replenishment arrives?
2. Which suppliers have longer lead times or weaker quality outcomes?
3. How do shipping carriers, transportation modes, and routes compare on cost and delivery time?
4. Which product categories generate the highest revenue and estimated profit?

## Project Preview

![Supply Chain & Inventory Operations Dashboard](images/dashboard_preview.png)

*Power BI dashboard showing inventory risk, supplier quality, logistics performance, and product profitability.*

## Tools & Technologies

- Python: Pandas, NumPy
- SQL: MySQL
- Visualization: Microsoft Power BI
- Development: Jupyter Notebook, VS Code

## Dataset

- Source: [Supply Chain Analysis Dataset – Kaggle](https://www.kaggle.com/datasets/harshsingh2209/supply-chain-analysis)
- Size: 100 rows (SKUs), 24 source columns
- Categories: Cosmetics, Haircare, Skincare

The cleaned dataset is saved in `dataset/cleaned/`. The original raw dataset is excluded from Git by the `.gitignore` file.

## Project Structure

```text
Supply-Chain-Inventory-Analysis/
├── Dashboard/
│   └── Supply_Chain_Inventory_Operations.pbix
├── dataset/
│   ├── raw/                  # Original source data; not committed
│   └── cleaned/
│       └── supply_chain_cleaned.csv
├── images/
│   ├── dashboard_preview.png
│   ├── average_defect_rate_by_supplier.png
│   ├── profit_contribution_analysis.png
│   ├── revenue_by_product_type.png
│   ├── shipping_cost_vs_delivery_time.png
│   └── stock_out_risk_distribution.png
├── notebook/
│   └── Supply_Chain_Analysis.ipynb
├── notebooks/                # Additional notebooks, if any
├── sql/
│   └── supply_chain_analysis.sql
├── .gitignore
└── README.md
```

Adjust the example filenames above if your local filenames differ.

## Key Findings

### Inventory Risk

Inventory coverage was estimated by comparing current stock with estimated daily demand and the assumed replenishment lead time.

- 81 of 100 SKUs were flagged as potential stock-out risks.
- 19 SKUs had sufficient estimated stock coverage.
- SKU68 had zero units in stock in the supplied dataset.

A risk flag means estimated days of stock are lower than the selected lead-time field. It is a screening indicator, not a confirmed future stock-out.

### Supplier Performance

- Supplier 4 had the highest average `lead_times` value (17.00) and the highest inspection failure rate (66.67%).
- Supplier 5 had the highest average `defect_rates` value (2.67).
- Supplier 3 had the lowest inspection failure rate (20.00%).

Inspection failure rate and defect rate are separate measures.

### Shipping & Logistics

**Carrier comparison**

| Carrier | Shipments | Average cost | Average shipping time |
|---|---:|---:|---:|
| Carrier B | 43 | 5.51 | 5.30 |
| Carrier A | 28 | 5.55 | 6.14 |
| Carrier C | 29 | 5.60 | 6.03 |

Carrier B had the lowest average shipping cost and shortest average shipping time in this sample.

**Transportation mode comparison**

| Mode | Shipments | Average cost | Average shipping time |
|---|---:|---:|---:|
| Sea | 17 | 4.97 | 7.12 |
| Rail | 28 | 5.47 | 6.57 |
| Road | 29 | 5.54 | 4.72 |
| Air | 26 | 6.02 | 5.12 |

Sea had the lowest average cost but the longest average shipping time. Road had the shortest average shipping time.

**Route comparison**

| Route | Shipments | Average cost | Average shipping time |
|---|---:|---:|---:|
| Route A | 43 | 5.38 | 6.02 |
| Route B | 37 | 5.55 | 5.70 |
| Route C | 20 | 5.90 | 5.25 |

Route A had the lowest average cost; Route C had the shortest average shipping time.

### Product Category Revenue & Estimated Profit

| Category | Total revenue | Estimated profit | Weighted estimated margin |
|---|---:|---:|---:|
| Skincare | 241,628.16 | 219,398.84 | 90.80% |
| Haircare | 174,455.39 | 157,126.53 | 90.07% |
| Cosmetics | 161,521.27 | 148,154.87 | 91.72% |

- Skincare generated the highest total revenue and estimated profit.
- Cosmetics had the highest weighted estimated profit margin.
- Haircare had the lowest weighted estimated profit margin.

The dataset currency is not confirmed, so values are shown without a currency symbol.

## Methodology & Important Assumptions

The source data does not fully document several time and cost fields. The following assumptions were used and should be validated before operational decisions are made.

### Inventory calculations

- `number_of_products_sold` was treated as sales over a 30-day period.
- `daily_demand` = `number_of_products_sold / 30`.
- `days_of_stock` = `stock_levels / daily_demand`.
- `lead_times` was provisionally treated as the replenishment lead-time field.
- A SKU was flagged as **Stock-out Risk** when `days_of_stock < lead_times`.
- Reorder-point calculations used a 3-day safety-stock assumption.

### Profit calculations

- `costs` was provisionally treated as the total-cost field.
- `estimated_profit` = `revenue_generated - costs`.
- Weighted estimated profit margin = `SUM(estimated_profit) / SUM(revenue_generated) × 100`.
- The definitions of `costs`, `manufacturing_costs`, and `shipping_costs` were not sufficiently documented to confirm whether they overlap. Manufacturing and shipping costs were not added again to `costs`.

### Data limitations

- The dataset contains `lead_times`, `lead_time`, `manufacturing_lead_time`, and `shipping_times`; their precise business definitions are not fully established.
- The unit or scale of `defect_rates` is not confirmed. Values are reported without assuming a percentage unit.
- The dataset is a small sample of 100 SKUs. Results are descriptive and may not generalize to a larger supply chain.
- Observed relationships do not establish causation.

## Power BI Dashboard

The dashboard includes:

- KPI cards for total revenue, total estimated profit, SKUs at risk, and average defect rate.
- Average defect rate by supplier.
- Stock-out risk distribution by product category.
- Profit contribution decomposition by carrier and product category.
- Revenue by product type.
- Shipping cost versus shipping time scatter plot.
- Average lead time by supplier.
- Product category slicer for interactive filtering.

## How to Explore

1. Clone or download this repository.
2. Open `notebook/Supply_Chain_Analysis.ipynb` in Jupyter Notebook to review the Python analysis.
3. Review `sql/supply_chain_analysis.sql` for the SQL queries and views.
4. Open the `.pbix` file in `Dashboard/` using Power BI Desktop.
5. To reproduce the analysis, obtain the source dataset from Kaggle and place it in `dataset/raw/` locally.

## Conclusion

The analysis highlights potential inventory coverage issues, supplier quality differences, and trade-offs between logistics cost and delivery time. Skincare contributes the largest total revenue and estimated profit in this sample, while cosmetics has the highest weighted estimated margin.

These findings are a starting point for further investigation. Before acting on reorder quantities, supplier rankings, or profit estimates, validate the underlying time periods, cost definitions, and data units.

## Author

**Sathvik Reddy**

Data Analytics Portfolio Project | Python | SQL | Power BI
