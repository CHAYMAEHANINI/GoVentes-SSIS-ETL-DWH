<div align="center">

# Business Intelligence: ETL and Data Warehouse

End-to-end Business Intelligence project: an **SSIS ETL pipeline** that loads sales data from an operational SQL Server database into a **staging area**, a **historised data warehouse** and a **star-schema data mart**, reported through a **Power BI dashboard**.

<p>
  <img src="https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" />
  <img src="https://img.shields.io/badge/SSMS-0078D4?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" />
  <img src="https://img.shields.io/badge/SSIS-5C2D91?style=for-the-badge&logo=visualstudio&logoColor=white" />
  <img src="https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" />
</p>

</div>

## Table of contents

1. [Project overview](#project-overview)
2. [Architecture](#architecture)
3. [ETL package](#etl-package)
4. [Data model](#data-model)
5. [Power BI dashboard](#power-bi-dashboard)
6. [Repository structure](#repository-structure)
7. [How to run](#how-to-run)
8. [Key findings](#key-findings)
9. [Known limitations and next steps](#known-limitations-and-next-steps)

## Project overview

| | |
|---|---|
| **Business domain** | B2B sales of outdoor and sports equipment through retailers and branches |
| **Source data** | 5 operational tables: 29 branches, 274 products, 847 retailer contacts, 53,267 orders, 446,024 order lines |
| **Period covered** | 12 Jan 2004 to 20 Jul 2007 (2007 is a partial year) |
| **Goal** | Build a reliable analytical layer and a dashboard to follow sales, margin, branches, customers and products |
| **Type of project** | Data engineering (ETL and data warehouse) with a BI reporting layer |

## Architecture

![Architecture](docs/images/architecture.png)

| Layer | Database | Role | Loading strategy |
|---|---|---|---|
| Source | `goventes` | Operational database | n/a |
| Staging | `GoVentes_STG` | Copy of the source tables plus a `RowHash` (SHA2-256 of the business columns) | Purged then fully reloaded at each run |
| Data Warehouse | `GoVentes_DWH` | Historised copy of the source | `MERGE`, **SCD Type 2** (history kept) |
| Data Mart | `GoVentes_DM` | Star schema for reporting | Dimensions: **SCD Type 1** (update in place), fact: incremental update and insert |
| Reporting | `GoVentes_Dashboard.pbix` | Power BI semantic model and report | Import mode from `GoVentes_DM` |

## ETL package

The whole pipeline is one SSIS package, `ssis/Package.dtsx`. The control flow runs in this order:

```
Purge_STG  →  Load_Staging  →  Load_DataWarehouse  →  Load_DM
```

1. **Purge_STG**: `TRUNCATE` of the five staging tables so each run starts clean.
2. **Load_Staging**: five data flows (branch, contact, details, header, product). Each extraction query computes the `RowHash` with `HASHBYTES('SHA2_256', ...)` over the business columns.
3. **Load_DataWarehouse**: one `MERGE` task per table (`MERGE_branch`, `MERGE_order_header`, `MERGE_order_details`, `MERGE_product`, `MERGE_retailer_contact`) implementing SCD Type 2:
   - new key: insert a current row (`IsCurrent = 1`, `DateDebutValidite = now`);
   - changed hash: close the current row (`IsCurrent = 0`, `DateFinValidite = now`) and insert the new version;
   - key missing from the source: close the current row (logical delete, nothing is physically deleted).
   The order tables use a transaction (`BEGIN TRY` / `ROLLBACK`) and `HOLDLOCK`.
4. **Load_DM**: `DimDate`, `Dim_Branch`, `Dim_product`, `Dim_RetailerContact` and finally `FactSales`.
   - `DimDate` is generated for every day of the years covered by the orders (calendar and fiscal attributes).
   - Dimensions read only the current DWH rows (`IsCurrent = 1`) and get a surrogate key.
   - `FactSales` is built from the current order lines joined to the current order headers and to the dimensions; changed lines are updated, new lines inserted.

Calculated columns in the fact table:

| Column | Formula |
|---|---|
| `TotalAmount` | `Quantity × UnitSalePrice` |
| `TotalCost` | `Quantity × UNIT_COST` |
| `Margin` | `TotalAmount − TotalCost` |

## Data model

The data mart is a classic star schema (one fact table, four dimensions, all relationships many-to-one).

![Star schema](docs/images/Star_Schema.png)

| Table | Grain / content | Key |
|---|---|---|
| `FactSales` | One row per order line: quantity, unit price, sale price, total amount, total cost, margin | `SaleID` |
| `DimDate` | One row per day: day, week, month, quarter, semester, year (calendar and fiscal) | `sk_Date` (yyyymmdd) |
| `DimBranch` | Branch city, state or province, country code | `sk_Branch` |
| `DimProduct` | Product type code, brand code, production cost, gross margin, image | `sk_Product` |
| `DimRetailerContact` | Retailer contact name, site code, e-mail | `sk_RetailerContact` |

## Power BI dashboard

`powerbi/GoVentes_Dashboard.pbix` connects to `GoVentes_DM` and contains three pages with a shared filter bar (year, quarter, branch, product type; the filters apply to all pages) and page navigation in the header. Measures are documented in [`powerbi/MEASURES.md`](powerbi/MEASURES.md).

> The images below are previews generated from the project data to document the layout. Replace them with screenshots from Power BI Desktop if you want exact renderings.

### 1. Overview

KPI cards (sales, growth vs prior year, gross margin, margin %, orders, average order value), seasonality by year, sales and margin by year, sales share by branch and sales by product type.

![Overview](docs/images/dashboard_1_overview.png)

### 2. Branches and customers

Branch ranking, order profile (volume vs ticket size), branch by year matrix and top retailer contacts.

![Branches and customers](docs/images/dashboard_2_branches_and_customers.png)

### 3. Products

Units, average selling price, distinct products and share of lines sold below cost, sales by product type, margin % by brand, product type profitability and top products.

![Products](docs/images/dashboard_3_products.png)

## Repository structure

```
GoVentes-SSIS-ETL-DWH/
├── ssis/                  SSIS project: Package.dtsx, parameters, connection managers
├── sql/
│   ├── GoVentes-DB/       Source database: schema and data (INSERT scripts)
│   ├── GoVentes_STG/      Staging tables
│   ├── GoVentes_DWH/      Data warehouse tables (SCD2 columns)
│   └── GoVentes_DM/       Data mart: dimensions and fact table
├── powerbi/               GoVentes_Dashboard.pbix and MEASURES.md
├── docs/images/           Architecture, star schema and dashboard images
└── GoVentes_BI.slnx       Visual Studio solution
```

## How to run

**Prerequisites:** SQL Server, SSMS, Visual Studio with *SQL Server Integration Services Projects*, Power BI Desktop.

1. **Create the databases.** For each folder in `sql/` (`GoVentes-DB`, `GoVentes_STG`, `GoVentes_DWH`, `GoVentes_DM`), run `00_create_database.sql` first, then the table scripts. The `CREATE DATABASE` scripts contain hard-coded file paths (`C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\`); adapt them to your instance.
2. **Load the source data.** The scripts in `sql/GoVentes-DB` also insert the data (`order_details.sql` is about 31 MB, so it can take a few minutes).
3. **Configure SSIS.** Open `GoVentes_BI.slnx`, then edit the four connection managers in `ssis/*.conmgr` so that `Data Source` points to your SQL Server instance (they currently use Windows authentication on the author's machine).
4. **Run the ETL.** Execute `Package.dtsx`. It can be run again at any time: staging is purged, the warehouse keeps history and the data mart is updated incrementally.
5. **Open the dashboard.** Open `powerbi/GoVentes_Dashboard.pbix`, change the data source if your server name differs (*Transform data → Data source settings*), then click **Refresh**.

**Quick checks after a run** (SSMS):

```sql
SELECT COUNT(*) FROM GoVentes_DM.dbo.FactSales;                         -- expected: 446,024
SELECT COUNT(*) FROM GoVentes_DWH.dbo.order_details WHERE IsCurrent = 1; -- expected: 446,024
SELECT SUM(TotalAmount) FROM GoVentes_DM.dbo.FactSales;                  -- about 4.69 billion
```

## Key findings

Values computed from the project data:

- **Total sales 4.69 B**, **gross margin 1.92 B (41.1 %)**, 53,256 orders with at least one line, 89.2 M units.
- **Growth:** sales grew every year (2004: 914 M, 2005: 1,159 M, 2006: 1,496 M). January to July 2007 is **+31.5 %** versus the same period of 2006.
- **Concentration:** the Genève branch generates about **31 % of sales** and **66 % of orders**, with a much lower average order value (about 41 K) than the other branches (100 K to 330 K).
- **Margin:** the margin rate is almost identical across branches (40.5 % to 41.8 %) but varies strongly by **product type (31.5 % to 65.7 %)** and by **brand (30.8 % to 67.9 %)**; pricing and product mix, not geography, drive profitability.
- **Data quality:** 2,113 order lines (0.5 %) are sold below unit cost; 1 order line references a product that is missing from the product table, so it has no product in the data mart.

## Known limitations and next steps

- **Codes without labels.** Product type, brand and country exist only as numeric codes in the source, so the dashboard shows codes. Adding the lookup tables (product type, brand, country) to the source, the warehouse and the dimensions would give readable names and enable a map by country.
- **Retailer and channel are not in the data mart.** The retailer name and the order method (one method represents about 79 % of sales) are in `order_header` but not in a dimension; adding `DimRetailer` and `DimOrderMethod` would allow customer and channel analysis.
- **Orphan product.** One order line has no matching product; consider an "Unknown" member in `DimProduct` instead of a null surrogate key.
- **Automation.** Deploy the package to the SSIS catalog and schedule it with SQL Server Agent; add row-count reconciliation between layers.
- **Environment.** Replace the hard-coded server name and file paths with package parameters.

## Tech stack

SQL Server, SSMS, SSIS (Visual Studio), T-SQL, DAX, Power BI Desktop.