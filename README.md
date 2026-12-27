# SQL Data Analytics Project

Exploratory and advanced analysis of **60,398 sales rows** in **PostgreSQL**, from a first look at the tables to two reusable reports, one for customers and one for products.

It uses the star schema from my [SQL Data Warehouse project](https://github.com/hg1107/SQL-DataWarehouse-Project).

## Key Findings

![Key findings](02_docs/key_findings.png)

- **VIP customers matter most.** They are 8.9% of customers but bring 36.7% of sales.
- **Bikes carry the business.** They are 25.2% of items sold and 96.5% of sales.
- **2013 was the breakout year.** Sales went from 5.8M in 2012 to 16.3M, after a 17% drop the year before.
- **Most customers buy once.** 11,617 of 18,482 customers (63%) placed a single order.
- **Two countries bring 62% of sales.** The United States (31.2%) and Australia (30.9%) are almost equal, but Australia has half as many customers.
- **165 of 295 products never sold.** 127 of them are components.

## Key Numbers

| Measure           | Value      |
|-------------------|------------|
| Total sales       | 29,356,250 |
| Orders            | 27,659     |
| Items sold        | 60,423     |
| Customers         | 18,484     |
| Products          | 295        |

## The Analysis

![Project roadmap](02_docs/Project%20Roadmap.png)

| Script | Question it answers |
|--------|---------------------|
| [01_database_exploration](03_scripts/01_database_exploration.sql) | Which tables and columns exist? |
| [02_dimensions_exploration](03_scripts/02_dimensions_exploration.sql) | Which countries, categories and products are there? |
| [03_date_range_exploration](03_scripts/03_date_range_exploration.sql) | What period does the data cover? |
| [04_measures_exploration](03_scripts/04_measures_exploration.sql) | What are the headline numbers? |
| [05_magnitude_analysis](03_scripts/05_magnitude_analysis.sql) | How do totals split by country, gender and category? |
| [06_ranking_analysis](03_scripts/06_ranking_analysis.sql) | Which products and customers are at the top and bottom? |
| [07_change_over_time_analysis](03_scripts/07_change_over_time_analysis.sql) | How do sales move by month and year? |
| [08_cumulative_analysis](03_scripts/08_cumulative_analysis.sql) | How do sales add up over time? |
| [09_performance_analysis](03_scripts/09_performance_analysis.sql) | Is each product above its average, and up or down on last year? |
| [10_part_to_whole_analysis](03_scripts/10_part_to_whole_analysis.sql) | Which category brings the most sales? |
| [11_data_segmentation](03_scripts/11_data_segmentation.sql) | How do products group by cost, and customers by spending? |
| [12_report_customers](03_scripts/12_report_customers.sql) | Creates the view `gold.report_customers` |
| [13_report_products](03_scripts/13_report_products.sql) | Creates the view `gold.report_products` |

**Customer segments:**

| Segment | Rule                                             | Customers | Share of sales |
|---------|--------------------------------------------------|-----------|----------------|
| VIP     | 12+ months of orders and more than 5,000 spent   | 1,653     | 36.7%          |
| Regular | 12+ months of orders and 5,000 or less spent     | 2,200     | 25.6%          |
| New     | Less than 12 months between first and last order | 14,629    | 37.8%          |

**SQL used:** joins, CTEs, subqueries, window functions (`RANK`, `LAG`, `SUM() OVER`, `AVG() OVER`), `CASE`, date functions and views.

## How to Run

**You need:** PostgreSQL with the `psql` client.

1. Clone the repository:

   ```bash
   git clone https://github.com/hg1107/Data-Analysis-Project.git
   cd Data-Analysis-Project
   ```

2. Create the database and load the data. Run this from the project root. It drops and recreates `datawarehouseanalytics` if it already exists:

   ```bash
   export PGHOST=localhost PGUSER=postgres
   psql -d postgres -f 03_scripts/00_init_database.sql
   ```

3. Run any script:

   ```bash
   psql -d datawarehouseanalytics -f 03_scripts/10_part_to_whole_analysis.sql
   ```

4. Create the two reports, then query them:

   ```bash
   psql -d datawarehouseanalytics -f 03_scripts/12_report_customers.sql
   psql -d datawarehouseanalytics -f 03_scripts/13_report_products.sql
   psql -d datawarehouseanalytics -c "SELECT * FROM gold.report_customers ORDER BY total_sales DESC LIMIT 10;"
   ```

## Notes on the Data

- Orders run from 29 December 2010 to 28 January 2014, so 2010 and 2014 are not full years.
- 19 rows have no order date. They count in the total sales but not in the time analysis, segments or reports.
- Ages and recency are calculated from today's date, so they change depending on when you run the reports.

## Repository Structure

```text
Data-Analysis-Project/
│
├── 01_datasets/
│   └── csv-files/          # Source data (the scripts load the gold files)
│
├── 02_docs/                # Key findings and roadmap images
│
├── 03_scripts/             # Setup script and 13 analysis scripts, in order
│
├── LICENSE
└── README.md
```

## Credits

Built by following the [SQL Data Analytics project](https://github.com/DataWithBaraa/sql-data-analytics-project) by **Baraa Khatib Salkini** ([Data With Baraa](https://www.youtube.com/@DataWithBaraa)). The dataset and analysis steps come from his course. The original uses SQL Server; this version is converted to PostgreSQL.

## License

Licensed under the [MIT License](LICENSE).
