[README.md](https://github.com/user-attachments/files/35776062/README.md)
# Olist E-commerce: Delivery Performance & Data Quality

End-to-end analysis of 99,441 orders from Olist, a Brazilian e-commerce marketplace: data cleaning and validation in **MySQL**, an interactive **Power BI** dashboard with **DAX**, and a reconciliation page to check that the dashboard matches SQL.

![Dashboard](images/dashboard.png)

## Business question

How reliable is order delivery, and which states have the biggest delay problems?

## Key findings

- **93.23% of orders arrived on time**: 89,936 of 96,470 evaluable orders were delivered on or before the estimated date.
- **Average delivery time was 12.56 days** from purchase to delivery.
- **Late orders were 10.62 days late on average, but the average is misleading.** 56% of late orders were 7 days late or less, and a few extreme cases (up to 188 days) push the mean up.
- **Volume and rate tell different stories.** São Paulo (SP) has the most late orders (1,820), but only a 4.5% late rate because of its size. Rio de Janeiro (RJ) has fewer (1,495) but a 12.1% rate, almost 3x SP.
- **Highest late rate:** Alagoas (AL) at 21.4%, among states with at least 100 evaluable orders.
- **Very low repeat purchase.** The 99,441 orders came from 96,096 unique customers, and only 3.1% of them (2,997) ordered more than once.

## Data quality checks

Records were documented, not deleted. Each metric defines which orders it can fairly evaluate.

| Check | Result | Treatment |
| --- | ---: | --- |
| Duplicate order or customer IDs | 0 | — |
| Orders without a matching customer | 0 | — |
| ZIP codes missing a leading zero | 23,995 | Restored to 5 digits with `LPAD` |
| Delivered orders with no delivery date | 8 | Kept; excluded from time metrics |
| Canceled orders with a delivery date | 6 | Kept; not reclassified |
| Shipped before purchase | 166 | Documented; purchase-to-delivery still valid |
| Delivered before shipping | 23 | Not used as transport times |

## Approach

1. **Load:** CSVs into staging tables, all columns as text.
2. **Clean:** trim text, restore ZIP codes, convert dates from text to `DATETIME` and confirm no values were lost (scripts `00`–`09`).
3. **Validate:** row counts, unique keys, the customer join, and date order (scripts `10`–`14`).
4. **Analyze:** delivery time, on-time rate, late orders by state and delay distribution (scripts `15`–`21`), plus repeat purchase rate (script `23`).
5. **Model:** a SQL view with flags for which orders each metric can evaluate (script `22`).
6. **Visualize:** a Power BI dashboard with 9 DAX measures, a state filter and a page reconciling every KPI against SQL.

## Repository structure

```
sql/        00–23  cleaning, validation and analysis scripts (MySQL, in order)
powerbi/    Olist_Entregas.pbix and the DAX measures
images/     dashboard and validation screenshots
```

## Tools

MySQL 8.0 · MySQL Workbench · Power BI Desktop · DAX · Power Query

## Data source

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) on Kaggle. The CSV files are not included in this repository; download them from Kaggle to reproduce the analysis.

## Author

Juan Adrián Malpica · [LinkedIn](https://www.linkedin.com/in/adri%C3%A1n-malpica-76b305296/) · [GitHub](https://github.com/adrian301910-coder)
