# Medicare Part D Drug Spend & Utilization Data Mart

A production-style analytics engineering project built with dbt and DuckDB on real CMS Medicare Part D data. This project demonstrates end-to-end data pipeline development including raw data ingestion, multi-layer dbt modeling, data quality testing, and BI dashboard delivery.

**Live Dashboard:** https://datastudio.google.com/reporting/b3399a8a-bb75-418e-bd6e-40c3140fb943

---

## Project Overview

Medicare Part D is the federal prescription drug benefit program primarily serving patients aged 65 and older. This project models prescriber-level drug utilization and spend data from the Centers for Medicare and Medicaid Services (CMS) to surface key metrics including total drug cost, cost per claim, cost per beneficiary, and the share of spend attributable to the 65+ population.

The analytical outputs are designed to support questions like:
- Which drugs drive the most total spend across Medicare Part D?
- Which prescriber specialties have the highest cost per claim?
- How does drug spend vary across states?
- What share of drug spend is attributable to patients aged 65 and older?

---

## Data Source

**CMS Medicare Part D Prescribers by Provider and Drug (2024)**
Source: data.cms.gov
Records: 10,000 prescriber-drug combinations sampled from the full dataset
Fields: Prescriber NPI, specialty, location, brand and generic drug names, total claims, total beneficiaries, total drug cost, day supply, and 65+ patient equivalents

---

## Tech Stack

- **dbt Core** — data transformation and modeling
- **DuckDB** — local embedded analytical database
- **SQL** — all transformation logic
- **Looker Studio** — BI dashboard and visualization
- **Python / pandas** — data sampling and export
- **Git / GitHub** — version control

---

## Project Structure
medicare_partd/
├── models/
│   ├── staging/
│   │   ├── stg_partd_prescribers.sql
│   │   └── schema.yml
│   ├── intermediate/
│   │   └── int_partd_drug_summary.sql
│   └── marts/
│       ├── mart_drug_spend.sql
│       └── mart_prescriber_utilization.sql
├── seeds/
│   └── partd_sample.csv
├── dbt_project.yml
└── README.md

---

## Data Model Architecture

### Staging Layer
`stg_partd_prescribers` — Cleans and standardizes raw CMS column names into readable snake_case fields. No business logic, just renaming and selecting relevant columns.

### Intermediate Layer
`int_partd_drug_summary` — Aggregates prescriber-level data to the drug, specialty, and state level. Calculates total claims, total drug cost, total beneficiaries, cost per claim, and cost per beneficiary. Also surfaces 65+ patient equivalents for Medicare-specific analysis.

### Mart Layer
`mart_drug_spend` — Final analytical table for drug spend analysis. Adds a calculated field for percentage of spend attributable to patients aged 65 and older. Designed for direct BI consumption.

`mart_prescriber_utilization` — Final analytical table aggregated at the prescriber level. Surfaces unique drugs prescribed, total claims, total beneficiaries, and cost per claim per provider.

---

## Data Quality Tests

dbt schema tests are defined in `models/staging/schema.yml` and run via `dbt test`. The following fields are tested for null values:

- `prescriber_npi`
- `generic_name`
- `total_drug_cost`
- `total_claims`

All 4 tests pass with zero errors.

---

## Dashboard

The Looker Studio dashboard includes:

- **KPI Scorecards** — Total Drug Spend, Total Claims, Total Beneficiaries, Total Prescribers
- **Top 10 Drugs by Total Spend** — vertical bar chart
- **Cost Per Claim by Prescriber Specialty** — vertical bar chart
- **Total Drug Spend by State** — US geographic map
- **% of Spend on 65+ Patients by Drug** — horizontal bar chart
- **Interactive filters** — dropdown controls for prescriber state and specialty

Live Dashboard: https://datastudio.google.com/reporting/b3399a8a-bb75-418e-bd6e-40c3140fb943

---

## How to Run

1. Clone the repository
git clone https://github.com/mqtruong/medicare-partd-dbt.git
cd medicare-partd-dbt

2. Install dependencies

3. Load seed data

4. Run all models

5. Run data quality tests

---

## Author

Minh Truong
linkedin.com/in/minh-truong-52148b116
github.com/mqtruong