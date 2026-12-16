<div align='center'>

# Business Intelligence: ETL and Data Warehouse

End-to-end Business Intelligence project: an SSIS ETL pipeline that loads sales data from an operational SQL Server database into a staging area, a data warehouse and a star-schema data mart, ready for reporting in Power BI.

</div>

## 🛠️ Tech Stack

<p align="center">
  <img src="https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" />
  <img src="https://img.shields.io/badge/SSMS-0078D4?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" />
  <img src="https://img.shields.io/badge/SSIS-5C2D91?style=for-the-badge&logo=visualstudio&logoColor=white" />
  <img src="https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" />
</p>

<div align='center'>

## Architecture

```
goventes (OLTP)  →  GoVentes_STG  →  GoVentes_DWH  →  GoVentes_DM  →  Power BI
   source            staging          warehouse         data mart       reporting
```

| Layer | Database | Role |
|---|---|---|
| Source | `goventes` | Operational database |
| Staging | `GoVentes_STG` | Raw copy of the source tables; purged after each load |
| Data Warehouse | `GoVentes_DWH` | Incremental load with `MERGE` (upsert) |
| Data Mart | `GoVentes_DM` | Star schema: `FactSales` + dimensions |

</div>

## ETL package (`ssis/Package.dtsx`)

The package is organised in sequence containers:

1. **Load_Staging**: five data flows (branch, contact, details, header, product).
2. **Load_DataWarehouse**: `MERGE_branch`, `MERGE_order_header`, `MERGE_order_details`, `MERGE_product`, `MERGE_retailer_contact`.
3. **Load_DM**: `DimDate`, `Dim_Branch`, `Dim_product`, `Dim_RetailerContact`, then `FactSales`.
4. **Purge_STG**: empties the staging tables.

## Repository structure

```
ssis/      SSIS project (package, parameters, connection managers)
sql/       Database scripts (DDL for STG, DWH, DM)  [to add]
docs/      Project report and images                [to add]
powerbi/   Power BI report (.pbix) and screenshots  [to add]
```

## How to run

1. Create the four databases in SQL Server and run the scripts in `sql/`.
2. Open `GoVentes_BI.slnx` in Visual Studio with SQL Server Integration Services Projects installed.
3. Update the connection managers in `ssis/*.conmgr` to point to your SQL Server instance (they currently use Windows authentication on the author's server).
4. Run `Package.dtsx`.

## Tech stack

SQL Server, SSMS, SSIS (Visual Studio), Power BI.
