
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
