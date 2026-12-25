# Enterprise BI Migration Blueprint: Legacy to Power BI & Snowflake

A production-ready technical blueprint demonstrating how to execute a **legacy-to-Power BI migration** for a high-volume fitness club chain (memberships, billing, check-ins, and club operations).

This project covers the complete analytical lifecycle required for enterprise BI modernization:
- **Report Rationalization:** Auditing legacy reports to deprecate, consolidate, or migrate.
- **Snowflake Semantic Modeling:** Designing clean, reusable star-schema SQL views.
- **Automated Data QA & Unit Testing:** Python reconciliation framework comparing legacy extracts vs. migrated Power BI/Snowflake outputs (`PASS / FAIL`).
- **DAX & Semantic Layer Standards:** Optimized enterprise KPIs with consistent business definitions.

## Repository Structure
- `docs/01_report_rationalization_matrix.md` — Audit of 12 legacy reports reduced to 4 core Power BI assets.
- `sql/snowflake_semantic_views.sql` — Production-style Snowflake DDL/views forming a Star Schema.
- `qa/reconcile_legacy_vs_pbi.py` — Automated unit-test script validating row counts, revenue totals, nulls, and variance thresholds.
- `docs/02_semantic_model_and_dax.md` — Star schema relationships and optimized DAX measures.

## Business Impact
- **67% reduction** in maintained reports (12 legacy -> 4 unified Power BI assets).
- **100% reconciliation accuracy** enforced via automated pre-release QA scripts.
- **Faster query performance** by shifting business logic and filtering into Snowflake views and star-schema dimensions.
