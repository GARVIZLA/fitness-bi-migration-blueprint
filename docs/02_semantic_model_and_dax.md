# Semantic Data Model & Optimized DAX Measures

## Star Schema Relationships
- `DIM_CLUBS[club_id]` (1) ──▶ (*) `FACT_MEMBERSHIP_BILLING[club_id]`
- `DIM_CLUBS[club_id]` (1) ──▶ (*) `FACT_CLUB_CHECKINS[club_id]`
- `DIM_MEMBERSHIP_TIER[tier_id]` (1) ──▶ (*) `FACT_MEMBERSHIP_BILLING[tier_id]`
- `DIM_DATE[date]` (1) ──▶ (*) `FACT_MEMBERSHIP_BILLING[billing_date]`
- `DIM_DATE[date]` (1) ──▶ (*) `FACT_CLUB_CHECKINS[checkin_date]`

*All relationships use single-direction cross-filtering (Dimension -> Fact) to prevent ambiguity and optimize VertiPaq performance.*

## Core DAX Measures

```dax
// 1. Total Net Revenue (Paid Transactions Only)
Total Net Revenue =
CALCULATE(
    SUM(FACT_MEMBERSHIP_BILLING[net_amount]),
    FACT_MEMBERSHIP_BILLING[payment_status] = "PAID"
)

// 2. Payment Failure Rate (%)
Payment Failure Rate =
VAR TotalTx = COUNTROWS(FACT_MEMBERSHIP_BILLING)
VAR FailedTx =
    CALCULATE(
        COUNTROWS(FACT_MEMBERSHIP_BILLING),
        FACT_MEMBERSHIP_BILLING[payment_status] = "FAILED"
    )
RETURN
    DIVIDE(FailedTx, TotalTx, 0)

// 3. Total Club Check-Ins
Total Check-Ins =
COUNTROWS(FACT_CLUB_CHECKINS)

// 4. Average Check-Ins per Active Member
Avg Check-Ins per Member =
DIVIDE(
    [Total Check-Ins],
    DISTINCTCOUNT(FACT_CLUB_CHECKINS[member_id]),
    0
)

