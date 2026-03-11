---
title: Data Warehouse Project
---

## Project Main Parts

- Requirements
- Data Architecture design
- Project initialisation
- Build Layers


## Project Tasks

- [X] Requirements
      - [ ] Requirement analysis and comprehension
        - [X] Data warehouse

- [X] Data Architecture Design
      - [X] Data management approach
            - [X] Medallion
      - [X] Design layers

- [ ] Project Init
      - [ ] Git repo outline
      - [ ] DB Schema
      - [ ] Naming convention :: snake_case

- [ ] Build layers
      - [ ] Bronze
      - [ ] Silver
      - [ ] Gold
---

## 🚀 Project Requirements

### Building the Data Warehouse (Data Engineering)

#### Objective
Develop a modern data warehouse using SQL Server | (MySQL Server) to consolidate sales data, enabling analytical reporting and informed decision-making.

#### Specifications
- **Data Sources**: Import data from two source systems (ERP and CRM) provided as CSV files.
- **Data Quality**: Cleanse and resolve data quality issues prior to analysis.
- **Integration**: Combine both sources into a single, user-friendly data model designed for analytical queries.
- **Scope**: Focus on the latest dataset only; historization of data is not required.
- **Documentation**: Provide clear documentation of the data model to support both business stakeholders and analytics teams.

## Data Architecture design

### Approach
The Medallion architceture: Bronze, Silver, Gold

#### Defiintion
Bronze: unprocessed, raw data as from sources.
Silver: clean, standardised data.
Gold  : business ready data

#### Objectives
Bronze: traceability and debugging
Silver: prepare data for analaysis
Gold  : data used for reporting and analytics

#### Object types
Bronze: tables
Silver: tables
Gold  : views

#### Load method
Bronze: full load (truncate and insert)
Silver: full load (truncate and insert)
Gold  : none

#### Data transformation
Bronze: none so data is as-is
Silver: cleaning, standiardisation/normalisation,derived columns, enrichment
Gold  : data integration, aggregation, business logic/rules

#### Data modelling
Bronze: none
Silver: none
Gold  : start schema, aggregated objects, flat tables

#### Target users
Bronze: data engineers
Silver: data analysts, data engineers
Gold  : data analysts, business users

---
