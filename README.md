# Retail Analytics ELT Pipeline (Snowflake + dbt)

## 🎯 Project Overview
This project implements a production-grade ELT pipeline transforming raw TPC-H data into an analytics-ready Star Schema. It demonstrates expertise in data modeling, incremental loading, and data quality governance.

## 🏗 Data Architecture
- **Bronze (RAW):** Raw TPC-H source data.
- **Silver (STAGING):** Cleaned views with standardized naming and hashed surrogate keys.
- **Gold (MARTS):** Optimized Fact and Dimension tables for business intelligence.

## 🚀 Key Engineering Features
- **Incremental Materialization:** Optimized `fact_orders` loading to minimize compute costs and maximize performance.
- **Data Quality:** 100% pass rate on referential integrity and uniqueness tests.
- **Modern Tooling:** Leveraged `dbt_utils` for scalable surrogate key generation.