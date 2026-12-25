-- ============================================================================
-- SNOWFLAKE SEMANTIC LAYER: STAR SCHEMA VIEWS FOR POWER BI
-- Purpose: Provide clean, deduplicated, query-folded views for DirectQuery/Import
-- ============================================================================

-- 1. Dimension: Clubs
CREATE OR REPLACE VIEW BI_SEMANTIC.DIM_CLUBS AS
SELECT
    club_id,
    UPPER(TRIM(club_name))          AS club_name,
    region_code,
    state_code,
    COALESCE(city, 'UNKNOWN')       AS city,
    open_date,
    is_active_flag
FROM RAW_OPS.CLUBS_MASTER
QUALIFY ROW_NUMBER() OVER (PARTITION BY club_id ORDER BY updated_at DESC) = 1;

-- 2. Dimension: Membership Tiers
CREATE OR REPLACE VIEW BI_SEMANTIC.DIM_MEMBERSHIP_TIER AS
SELECT
    tier_id,
    tier_name,                      -- e.g., Classic, Black Card
    monthly_base_price,
    annual_fee_amount,
    allows_guest_privileges
FROM RAW_BILLING.MEMBERSHIP_TIERS;

-- 3. Fact: Membership Billing (Grain: 1 row per invoice/transaction)
CREATE OR REPLACE VIEW BI_SEMANTIC.FACT_MEMBERSHIP_BILLING AS
SELECT
    transaction_id,
    member_id,
    club_id,
    tier_id,
    DATE_TRUNC('DAY', billing_date)::DATE AS billing_date,
    billing_type,                   -- 'MONTHLY_DUES', 'ANNUAL_FEE', 'ENROLLMENT'
    payment_status,                 -- 'PAID', 'FAILED', 'REFUNDED'
    gross_amount,
    discount_amount,
    (gross_amount - discount_amount) AS net_amount
FROM RAW_BILLING.TRANSACTIONS
WHERE billing_date >= DATEADD(YEAR, -3, CURRENT_DATE());

-- 4. Fact: Club Check-Ins (Grain: 1 row per member visit)
CREATE OR REPLACE VIEW BI_SEMANTIC.FACT_CLUB_CHECKINS AS
SELECT
    checkin_id,
    member_id,
    club_id,
    checkin_timestamp::DATE         AS checkin_date,
    HOUR(checkin_timestamp)         AS checkin_hour,
    DAYNAME(checkin_timestamp)      AS checkin_day_of_week
FROM RAW_OPS.MEMBER_CHECKINS
WHERE checkin_timestamp >= DATEADD(YEAR, -2, CURRENT_DATE());
