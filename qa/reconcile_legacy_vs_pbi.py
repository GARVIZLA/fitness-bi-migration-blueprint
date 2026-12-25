"""
Automated QA & Unit Test Framework: Legacy vs. Migrated Power BI/Snowflake
Validates row counts, null keys, and financial totals within tolerance.
"""

import pandas as pd

TOLERANCE_AMOUNT = 0.01  # Max allowed variance ($0.01)

def run_reconciliation(legacy_df: pd.DataFrame, migrated_df: pd.DataFrame) -> None:
    tests = []

    # Test 1: Row Count Match
    row_diff = len(migrated_df) - len(legacy_df)
    tests.append(("Row Count Match", row_diff == 0, f"Diff: {row_diff} rows"))

    # Test 2: Net Revenue Total Reconciliation
    legacy_rev = round(legacy_df["net_amount"].sum(), 2)
    migrated_rev = round(migrated_df["net_amount"].sum(), 2)
    rev_diff = round(abs(migrated_rev - legacy_rev), 2)
    tests.append((
        "Net Revenue Total",
        rev_diff <= TOLERANCE_AMOUNT,
        f"Legacy: ${legacy_rev:,.2f} | Migrated: ${migrated_rev:,.2f} | Diff: ${rev_diff:,.2f}"
    ))

    # Test 3: No Null Primary Keys in Migrated Output
    null_keys = int(migrated_df["transaction_id"].isna().sum())
    tests.append(("Null Primary Keys Check", null_keys == 0, f"Nulls found: {null_keys}"))

    # Print QA Report
    print("=== MIGRATION QA UNIT TEST REPORT ===")
    for name, passed, detail in tests:
        status = "PASS" if passed else "FAIL"
        print(f"[{status}] {name:<25} -> {detail}")

if __name__ == "__main__":
    # Sample simulation data
    legacy = pd.DataFrame({
        "transaction_id": [101, 102, 103, 104],
        "net_amount": [24.99, 24.99, 15.00, 49.00]
    })
    migrated = pd.DataFrame({
        "transaction_id": [101, 102, 103, 104],
        "net_amount": [24.99, 24.99, 15.00, 49.00]
    })
    run_reconciliation(legacy, migrated)
