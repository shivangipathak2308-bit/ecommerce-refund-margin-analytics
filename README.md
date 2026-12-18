# E-Commerce Sales & Returns Analytics

**Tools:** SQL · Power BI · Power Query · DAX

![Dashboard](dashboard.png)

## Business Problem

An online retailer wants to understand **where its sales and profit come from, when demand peaks, and which products are returned most often**. This project analyses five years of order data (2021–2025) to answer:

1. Which product categories and customer segments drive revenue?
2. How do sales and profit change over time?
3. Are returns concentrated in specific categories?

## Dataset

- **Source:** Kaggle – *E-Commerce Sales Return Analytics*
- **Period:** January 2021 – December 2025
- **Tables:** customers, orders, order items, product catalogue

## Data Model

A star-style model with one-to-many relationships:

```
customer_master (1) ──► orders (*)
orders (1)          ──► order_items (*)
product_catalog (1) ──► order_items (*)
```

## Key Metrics

| Metric | Value |
|---|---:|
| Total Net Sales | 192.40M |
| Total Profit | 76.15M |
| Profit Margin | 39.58% |
| Return Rate | 6.85% |

## Key Findings

| Area | Finding |
|---|---|
| **Category concentration** | **Electronics** is the top category at **41M (≈21% of sales)**. The top 3 (Electronics, Jewelry 26M, Home Appliances 25M) generate **almost half of all revenue** |
| **Seasonality** ⭐ | Sales **peak every December** (about 5M vs 2.5–3M in a typical month), consistently from 2021 to 2025 |
| **Holiday profit** | Profit does **not rise in line with December sales**, which suggests holiday discounting reduces margins during the peak |
| **Returns** | Return rates are **similar across all categories (6.84%–7.21%)**, so returns are a company-wide issue rather than a single-category problem. **Automotive** is highest at **7.21%** |
| **Customer segments** | **Consumer** customers bring in **55%** of sales, **Premium 25%**, and VIP and Business about **10% each** |

## Recommendations

1. **Plan for December:** increase inventory and marketing for the top 3 categories ahead of the holiday peak.
2. **Protect holiday margins:** review December discount levels, since the extra sales are not adding proportional profit.
3. **Reduce returns company-wide:** improve product descriptions, sizing and quality checks across all categories, starting with **Automotive**.
4. **Grow high-value segments:** use loyalty offers to move Consumer customers towards the Premium and VIP tiers.

## Technical Highlights

- **SQL:** business queries for sales, profit, segments and returns
- **Power Query:** data types and preparation
- **DAX measures:** Net Sales, Profit, Profit Margin, Return Rate
- **Return Rate fix:** returns are counted through `order_items`, so the rate correctly responds to the product-category filter:

```DAX
Return Rate % =
VAR TotalOrders = DISTINCTCOUNT(order_items[order_id])
VAR ReturnedOrders =
    CALCULATE(DISTINCTCOUNT(order_items[order_id]), Orders[order_status] = "Returned")
RETURN DIVIDE(ReturnedOrders, TotalOrders, 0)
```

- **Interactivity:** region and order-date slicers filter every visual

## Power BI File

The `.pbix` file is larger than GitHub's 25 MB upload limit, so it is hosted on Google Drive:

📥 **[Download the Power BI report (.pbix)](https://drive.google.com/file/d/1c55qg5FBJaeYjOQKVeprFpiomulfT3Pa/view?usp=sharing)**

## Repository Contents

| File | Description |
|---|---|
| `*.sql` | SQL analysis queries |
| `dashboard.png` | Dashboard screenshot |
| `README.md` | Project documentation |

## Skills Demonstrated

SQL · Data modelling · DAX (CALCULATE, filter context) · Power Query · Dashboard design · Business insight and recommendations

---
**Author:** Shivangi Pathak · [GitHub](https://github.com/shivangipathak2308-bit)
