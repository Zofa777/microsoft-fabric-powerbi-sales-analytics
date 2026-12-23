
# End-to-End Sales Analytics with Microsoft Fabric and Power BI

## Project Overview

This project demonstrates an end-to-end Business Intelligence solution using Microsoft Fabric and Power BI to analyze retail sales data from the Contoso sample company.

The solution covers data ingestion, transformation, storage, pipeline orchestration, dimensional modeling, DAX calculations, and interactive business reporting.

## Project Objectives

- Build an end-to-end BI solution using Microsoft Fabric.
- Ingest and transform data using Dataflow Gen2.
- Store structured data in a Fabric Lakehouse.
- Automate data refresh using Fabric Pipelines.
- Configure email notifications for pipeline failures.
- Build a Direct Lake semantic model using dimensional modeling.
- Develop business metrics using DAX.
- Create interactive Power BI reports to support business decisions.

## Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Fabric | Unified analytics platform |
| OneLake | Centralized data storage |
| Lakehouse | Data storage using Delta tables |
| Dataflow Gen2 | Data ingestion and transformation |
| Power Query | Data preparation |
| Fabric Pipelines | Workflow orchestration |
| Direct Lake | Semantic model storage mode |
| DAX | Business calculations and KPIs |
| Power BI | Data visualization and reporting |
| SQL | Data exploration and validation |
| Git and GitHub | Version control and documentation |

## Project Architecture

```mermaid
flowchart TD
    A[Contoso Dataset - CSV and Parquet] --> B[Dataflow Gen2]
    B --> C[Fabric Lakehouse - OneLake]
    C --> D[Direct Lake Semantic Model]
    D --> E[Power BI Report]
    F[Fabric Pipeline] -->|Scheduled Refresh| B
    B -.->|On Failure| G[Email Notification]
```

## Dataset

The project uses the Microsoft Contoso sample retail sales dataset.

| Table | Type |
|---|---|
| FactOnlineSales | Fact |
| DimCustomer | Dimension |
| DimDate | Dimension |
| DimEmployee | Dimension |
| DimProduct | Dimension |
| DimStore | Dimension |

## Project Roadmap

- [ ] Assignment 1: Microsoft Fabric and Lakehouse Setup
- [ ] Assignment 2: Data Ingestion with Dataflow Gen2
- [ ] Assignment 3: Pipeline Orchestration and Monitoring
- [ ] Assignment 4: Semantic Modeling and Power BI Reporting
- [ ] Assignment 5: Advanced Analytics and Portfolio Enhancements

## Repository Structure

```text
microsoft-fabric-powerbi-sales-analytics/
├── architecture/
├── dax/
├── docs/
├── reports/
├── screenshots/
├── sql/
└── README.md
```


# Assignment 1

- Signed up in [app.fabric.microsoft.com](https://app.fabric.microsoft.com/) with school account (you can you either school or work account)
- Activated the 60-day Microsoft Fabric and Power BI trial
- Chose a Canada Central region and created the new workspace called fabric-bi-project
- Activated The Fabric Trial
- In workspace selected `New item` -> Lakehouse and named it as SalesLakehouse.
- Downloaded the [ContosoSales Power Query template](./docs/ContosoSales.pqt?raw=true) required for data ingestion using Dataflow Gen2.

## Result

Successfully configured the Microsoft Fabric Environment and created an empty Lakehouse ready for data ingestion

- ![SalesLakehouse Workspace](./screenshots/Lakehouse_Workspace_screenshot.png)

# Assignment 2
- On top of the screen chose `Get data` -> `New Dataflow Gen2` and named it as OnlineSalesDataflow.
- Selected `Import from a Power Query template` and choose ContosoSales.pqt
- Selected the `DimDate`  then `Configure connection` ,  under Authentication kind chose **Anonymous** -> **Connect**
- In `DimDate` changed the column type of `DateKey` to **Date/time**. In the Change column type window chose `Replace Current`
- Checked the Data destination at the right bottom. It should be **Lakehouse** with update method **Replace**
- Removed the **Data destination** of `FactOnlineSales`
- Clicked + -> Lakehouse, kept **New table** -> **Next**
- Turned off `Use automatic settings`. Changed `Update method` into `Append` -> **Save settings**
- On home tab selected Save & run.

# Ingested tables into Lakehouse

- ![Ingested tables](./screenshots/Lakehouse_ingested_tables.png)


### SQL Data Validation

- Opened the SQL analytics endpoint of `SalesLakehouse`.
- Created a new SQL query to validate the row counts of the six analytical tables.
- Used `COUNT(*)` and `UNION ALL` to retrieve the total number of records for each table.


```sql
SELECT 'DimCustomer' AS TableName, COUNT(*) AS TotalRows
FROM dbo.DimCustomer
UNION ALL
SELECT 'DimDate', COUNT(*)
FROM dbo.DimDate
UNION ALL
SELECT 'DimEmployee', COUNT(*)
FROM dbo.DimEmployee
UNION ALL
SELECT 'DimProduct', COUNT(*)
FROM dbo.DimProduct
UNION ALL
SELECT 'DimStore', COUNT(*)
FROM dbo.DimStore
UNION ALL
SELECT 'FactOnlineSales', COUNT(*)
FROM dbo.FactOnlineSales;
```


| Table | Row Count |
|---|---:|
| DimCustomer | 18,869 |
| DimDate | 1,826 |
| DimEmployee | 293 |
| DimProduct | 2,517 |
| DimStore | 307 |
| FactOnlineSales | 6,750,000 |

### Data Quality Validation

- Validated the uniqueness of `OnlineSalesKey` in the `FactOnlineSales` table.
- Used `COUNT(*)` and `COUNT(DISTINCT OnlineSalesKey)` to identify potential duplicate records.
- Confirmed that all sales transaction keys were unique and non-null.


```sql
SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT OnlineSalesKey) AS UniqueSalesKeys,
    COUNT(*) - COUNT(DISTINCT OnlineSalesKey) AS DuplicateRows
FROM dbo.FactOnlineSales;
```


| Validation Metric | Result |
|---|---:|
| Total sales records | 6,750,000 |
| Unique sales keys | 6,750,000 |
| Duplicate records | 0 |




# Assignment 3

## Create a dataflow on a daily basis and send email in case of fail

1. Navigated to the existing project and clicked **New item** -> **Pipeline** and named it **SalesPipeline** and clicked **Create**

2. Inside of created **SalesPipeline** selected **Pipeline activity** -> **Dataflow**. Under the **General** gave it `OnlineSalesActivity` name. In **Settings** selected `OnlineSalesDataflow`

3. On the **Activites tab** added **Office365 Outlook** activity. Under **General** gave it **Mail on failure** name.

4. Clicked **Settings** -> inside of **To** -> wrote my email. **Subject** -> **Pipeline failure**. In **Body**, selected **View in expression builder** and paste:

``` text 
@concat(
    'Pipeline: '
    , pipeline().Pipeline
    , '<br>'
    , 'Workspace: '
    , pipeline().DataFactory
    , '<br>'
    , 'Time: '
    , utcnow()
) 
```
5. Dragged the **On fail** ('X') from OnlineSalesActivity Dataflow to **Mail on failure**
6. ON the **Home tab**, selected **Schedule** -> **Failure notifications** -> my email. Selected **Schedules** -> **Repeat** = **Daily**, **Time of day** = 12:00 AM and Saved
7. Selected **Run** -> **Save and run** and waited until it succeeded (it mat take up to several minutes)

### Pipeline Execution Results

- **Pipeline status:** Succeeded
- **Dataflow activity status:** Succeeded
- **Execution duration:** 2 minutes and 44 seconds
- **Failure notification:** Not triggered, as expected

![SalesPipeline_successful_run](./screenshots/SalesPipeline_successful_run.png)


### Schedule Management

Disabled the daily pipeline schedule after successful validation
to prevent repeated fact table ingestion, potential duplicate
records, and unnecessary Fabric capacity consumption.