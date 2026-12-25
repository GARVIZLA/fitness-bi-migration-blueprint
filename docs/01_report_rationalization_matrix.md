# Report Rationalization Matrix (Pilot Phase)

Before migrating to Power BI, 12 legacy reports were audited for usage, data overlap, and business criticality. **Result: 12 legacy reports rationalized down to 4 governed Power BI semantic assets.**

| Legacy Report ID | Legacy Report Name | Monthly Views | Overlap / Issues | Decision | Target Power BI Asset |
| :--- | :--- | :---: | :--- | :--- | :--- |
| LGC-001 | Daily Membership Sales v1 | 2 | Superseded by v2 | **Deprecate** | N/A |
| LGC-002 | Daily Membership Sales v2_FINAL | 145 | Manual Excel joins | **Migrate** | `Exec_Membership_Overview` |
| LGC-003 | Active Members by Club (CSV) | 90 | Same base metrics as LGC-002 | **Consolidate** | `Exec_Membership_Overview` |
| LGC-004 | Classic vs Black Card Mix | 64 | Duplicate KPI logic | **Consolidate** | `Exec_Membership_Overview` |
| LGC-005 | Monthly Recurring Revenue (MRR) | 110 | Hardcoded SQL filters | **Migrate** | `Finance_Billing_Reconciliation` |
| LGC-006 | Failed Payments & Chargebacks | 85 | Inconsistent date logic | **Consolidate** | `Finance_Billing_Reconciliation` |
| LGC-007 | Annual Fee Billing Export | 40 | Manual pivot table | **Consolidate** | `Finance_Billing_Reconciliation` |
| LGC-008 | Club Check-Ins Hourly | 75 | Raw table dump | **Migrate** | `Club_Operations_Traffic` |
| LGC-009 | Peak Hour Capacity Tracker | 38 | Subset of LGC-008 | **Consolidate** | `Club_Operations_Traffic` |
| LGC-010 | Ad-hoc Cancel Report 2023 | 0 | Unused > 12 months | **Deprecate** | N/A |
| LGC-011 | Retention & Churn Cohort | 120 | Critical executive KPI | **Migrate** | `Retention_Churn_Analytics` |
| LGC-012 | Regional Manager Weekly Deck | 5 | Manual screenshots | **Deprecate** | Replaced by Power BI App |
