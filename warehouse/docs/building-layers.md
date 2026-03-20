---
title: Building the layers
---

## Bronze layer

### Steps

#### Analysing:
- Interview the source system experts
- Business context/ownership
    - Who owns the data?
    - What business process does it support?
    - What about the system and data documentation?
    - Show the existing data model and data catalog
- Architecture and tech stack
    - How is it stored? 
    - what are the integration capabilities? (kafka, )
- Extract and Load
    - Incremental vs full load
    - Data scope and historical needs
    - Expected size of the extracts
    - data volume limitations
    - how to avoid negative impact on the system's performance
    - authentification and authorisation (tokens, ssh, VPN, IP whitelisting)

#### Coding:
- [X] Data ingestion

#### Validating
- [X] Data completeness and schema checks

#### Docs and versions:
- [X] documentation and versioning in git

## Silver layer

### Steps

#### Analysis
- Explore and understand the data

#### Code
- Data cleansing
  -  Check the quality of Bronze
  -  Write data transfromations
  -  Insert in here :: Silver
  -  Write metadata column

#### Validating
- Data correctness check

#### Documents and versions
- Data documentation and git versions

#### Business Rules
- Sales can't be null, zero or negative
- Sales = quantity * price
- ? Sales < 0, quantiyt * price
- ? Price in (0, NULL), Sales / quantity
- ? Price < 0, ABS(Price)

## Gold Layer

### Steps

#### Analysis
- Explore business objectives

#### Code
- Data integration
   - Bulid the business object
   - choose type : dimension vs fact
   - rename to friendly names

#### Validate
- [X] Data integration checks

#### Document
- Create data model
    - [X] Star Schema : simple, easy, fact and dimension
    - Snowflake Schema : complex, large datasets, fact, dimension and subdimensions
- Create data catalog
- Relate to the data flow

#### Version control
- Commit and push to GH.


### Dimension vs Fact

#### Dimensions

Give descriptive information that give context to the data.
- Who What Where

####  Fact
Quantitative information that repersents events.
- How much? How many?
- Connect to the surrogate keys in the dimension tables using the surrogate keys.

#### Making a surrogate key
- ROW_Number window function
