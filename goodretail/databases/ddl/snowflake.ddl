-- GoodRetail mart: the tables the goodretail_demo workspace reads.
--
-- For reference only. The data lives in the public Snowflake schema
-- GOODDATA_DEMO_DATABASE.GOODRETAIL, which a generator inside Snowflake extends by one
-- business day every night. The generator is not part of this repository.
-- Running this file replaces every table in the schema and leaves it empty.

CREATE OR REPLACE TABLE goodretail.dim_date (
    date_id                                DATE NOT NULL,
    day_of_week                            NUMBER(1),
    day_name                               VARCHAR(10),
    is_weekend                             BOOLEAN,
    iso_week                               NUMBER(2),
    week_start_date                        DATE,
    month_start_date                       DATE,
    month_name                             VARCHAR(10),
    quarter_num                            NUMBER(1),
    year_num                               NUMBER(4),
    fiscal_month                           NUMBER(2),
    fiscal_quarter                         NUMBER(1),
    fiscal_year                            NUMBER(4),
    is_holiday                             BOOLEAN,
    season                                 VARCHAR(20),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_date PRIMARY KEY (date_id)
);

CREATE OR REPLACE TABLE goodretail.dim_store (
    store_id                               VARCHAR(12) NOT NULL,
    store_code                             VARCHAR(12),
    store_name                             VARCHAR(80),
    store_type                             VARCHAR(24),
    format_name                            VARCHAR(30),
    format_size_band                       VARCHAR(20),
    district_name                          VARCHAR(60),
    city_name                              VARCHAR(60),
    country_name                           VARCHAR(60),
    country_iso2                           VARCHAR(2),
    sales_region                           VARCHAR(40),
    local_currency_code                    VARCHAR(3),
    latitude                               NUMBER(9,6),
    longitude                              NUMBER(9,6),
    opening_date                           DATE,
    closing_date                           DATE,
    last_remodel_date                      DATE,
    is_active                              BOOLEAN,
    is_comparable_store                    BOOLEAN,
    sales_area_sqm                         NUMBER(9,2),
    floor_area_sqm                         NUMBER(9,2),
    checkout_count                         NUMBER(3),
    weekly_opening_hours                   NUMBER(5,1),
    store_manager_name                     VARCHAR(80),
    store_manager_employee_id              VARCHAR(12),
    district_manager_name                  VARCHAR(80),
    district_manager_employee_id           VARCHAR(12),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_store PRIMARY KEY (store_id),
    CONSTRAINT uq_dim_store_store_code UNIQUE (store_code)
);

CREATE OR REPLACE TABLE goodretail.dim_product (
    product_id                             VARCHAR(12) NOT NULL,
    sku                                    VARCHAR(20),
    product_name                           VARCHAR(120),
    merch_department                       VARCHAR(40),
    category_name                          VARCHAR(60),
    subcategory_name                       VARCHAR(60),
    brand_name                             VARCHAR(60),
    brand_type                             VARCHAR(30),
    supplier_id                            VARCHAR(12),
    revenue_share_pct                      NUMBER(5,2),
    unit_of_measure                        VARCHAR(10),
    pack_size                              VARCHAR(20),
    pack_quantity                          NUMBER(10,3),
    pack_uom                               VARCHAR(10),
    launch_date                            DATE,
    discontinued_date                      DATE,
    lifecycle_status                       VARCHAR(20),
    is_perishable                          BOOLEAN,
    shelf_life_days                        NUMBER(5),
    storage_condition                      VARCHAR(20),
    current_list_price_chf                 NUMBER(18,4),
    current_unit_cost_chf                  NUMBER(18,4),
    is_active                              BOOLEAN,
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_product PRIMARY KEY (product_id),
    CONSTRAINT uq_dim_product_sku UNIQUE (sku)
);

CREATE OR REPLACE TABLE goodretail.dim_supplier (
    supplier_id                            VARCHAR(12) NOT NULL,
    supplier_name                          VARCHAR(80),
    relationship_type                      VARCHAR(40),
    supplier_category                      VARCHAR(60),
    country_name                           VARCHAR(60),
    sales_region                           VARCHAR(40),
    partner_portal_enabled                 BOOLEAN,
    tenant_workspace_id                    VARCHAR(40),
    onboarding_date                        DATE,
    contract_end_date                      DATE,
    contracted_lead_time_days              NUMBER(5),
    payment_terms_days                     NUMBER(5),
    is_active                              BOOLEAN,
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_supplier PRIMARY KEY (supplier_id)
);

CREATE OR REPLACE TABLE goodretail.dim_employee (
    employee_id                            VARCHAR(12) NOT NULL,
    employee_ref                           VARCHAR(20),
    employee_name                          VARCHAR(80),
    home_store_id                          VARCHAR(12),
    job_role                               VARCHAR(60),
    org_function                           VARCHAR(60),
    job_level                              VARCHAR(20),
    is_people_manager                      BOOLEAN,
    employment_type                        VARCHAR(20),
    contract_hours_per_week                NUMBER(5,1),
    hire_date                              DATE,
    termination_date                       DATE,
    leaver_reason                          VARCHAR(40),
    is_active                              BOOLEAN,
    current_hourly_rate_chf                NUMBER(9,2),
    current_annual_salary_chf              NUMBER(12,2),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_employee PRIMARY KEY (employee_id),
    CONSTRAINT uq_dim_employee_employee_ref UNIQUE (employee_ref)
);

CREATE OR REPLACE TABLE goodretail.dim_member (
    member_id                              VARCHAR(12) NOT NULL,
    member_ref                             VARCHAR(20),
    home_city                              VARCHAR(60),
    country_name                           VARCHAR(60),
    sales_region                           VARCHAR(40),
    current_tier_id                        VARCHAR(12),
    current_tier                           VARCHAR(20),
    current_tier_rank                      NUMBER(2),
    signup_date                            DATE,
    member_status                          VARCHAR(20),
    age_band                               VARCHAR(20),
    gender                                 VARCHAR(20),
    marketing_opt_in                       BOOLEAN,
    acquisition_channel                    VARCHAR(40),
    churn_date                             DATE,
    is_sentinel_member                     BOOLEAN,
    lifetime_spend_chf                     NUMBER(18,2),
    lifetime_points                        NUMBER(12),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_member PRIMARY KEY (member_id),
    CONSTRAINT uq_dim_member_member_ref UNIQUE (member_ref)
);

CREATE OR REPLACE TABLE goodretail.dim_loyalty_tier (
    tier_id                                VARCHAR(12) NOT NULL,
    tier_name                              VARCHAR(20),
    tier_rank                              NUMBER(2),
    points_threshold                       NUMBER(12),
    earn_rate                              NUMBER(9,4),
    discount_rate                          NUMBER(5,2),
    is_active                              BOOLEAN,
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_loyalty_tier PRIMARY KEY (tier_id),
    CONSTRAINT uq_dim_loyalty_tier_tier_name UNIQUE (tier_name)
);

CREATE OR REPLACE TABLE goodretail.dim_promotion (
    promotion_id                           VARCHAR(12) NOT NULL,
    promotion_name                         VARCHAR(80),
    mechanic                               VARCHAR(30),
    funding_type                           VARCHAR(30),
    campaign_id                            VARCHAR(12),
    start_date                             DATE,
    end_date                               DATE,
    discount_pct                           NUMBER(5,2),
    planned_uplift_pct                     NUMBER(5,2),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_promotion PRIMARY KEY (promotion_id)
);

CREATE OR REPLACE TABLE goodretail.dim_campaign (
    campaign_id                            VARCHAR(12) NOT NULL,
    campaign_name                          VARCHAR(80),
    campaign_type                          VARCHAR(40),
    campaign_channel                       VARCHAR(40),
    target_segment                         VARCHAR(60),
    start_date                             DATE,
    end_date                               DATE,
    budget_chf                             NUMBER(18,2),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_campaign PRIMARY KEY (campaign_id)
);

CREATE OR REPLACE TABLE goodretail.dim_tag (
    tag_id                                 VARCHAR(10) NOT NULL,
    tag_name                               VARCHAR(40),
    tag_group                              VARCHAR(40),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_dim_tag PRIMARY KEY (tag_id)
);

CREATE OR REPLACE TABLE goodretail.brg_product_tag (
    product_tag_id                         VARCHAR(30) NOT NULL,
    product_id                             VARCHAR(12),
    tag_id                                 VARCHAR(10),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_brg_product_tag PRIMARY KEY (product_tag_id)
);

CREATE OR REPLACE TABLE goodretail.brg_product_supplier (
    product_supplier_id                    VARCHAR(40) NOT NULL,
    product_id                             VARCHAR(12) NOT NULL,
    supplier_id                            VARCHAR(12) NOT NULL,
    is_primary_source                      BOOLEAN,
    negotiated_unit_cost_chf               NUMBER(18,4),
    min_order_qty                          NUMBER(18,3),
    agreed_lead_time_days                  NUMBER(5),
    valid_from                             DATE NOT NULL,
    valid_to                               DATE,
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_brg_product_supplier PRIMARY KEY (product_supplier_id)
);

CREATE OR REPLACE TABLE goodretail.brg_promotion_product (
    promotion_product_id                   VARCHAR(30) NOT NULL,
    promotion_id                           VARCHAR(12),
    product_id                             VARCHAR(12),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_brg_promotion_product PRIMARY KEY (promotion_product_id)
);

CREATE OR REPLACE TABLE goodretail.brg_employee_store_coverage (
    employee_store_coverage_id             VARCHAR(40) NOT NULL,
    employee_id                            VARCHAR(12) NOT NULL,
    store_id                               VARCHAR(12) NOT NULL,
    allocation_pct                         NUMBER(5,2),
    assignment_start_date                  DATE NOT NULL,
    assignment_end_date                    DATE,
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_brg_employee_store_coverage PRIMARY KEY (employee_store_coverage_id)
);

CREATE OR REPLACE TABLE goodretail.fct_sales (
    sales_line_id                          VARCHAR(24) NOT NULL,
    transaction_id                         VARCHAR(20),
    receipt_number                         VARCHAR(24),
    line_number                            NUMBER(4),
    sale_date_id                           DATE,
    store_id                               VARCHAR(12),
    product_id                             VARCHAR(12),
    supplier_id                            VARCHAR(12),
    cashier_employee_id                    VARCHAR(12),
    member_id                              VARCHAR(12),
    promotion_id                           VARCHAR(12),
    transaction_ts                         TIMESTAMP_NTZ,
    transaction_hour                       NUMBER(2),
    channel                                VARCHAR(30),
    payment_method                         VARCHAR(30),
    transaction_type                       VARCHAR(20),
    return_reason                          VARCHAR(40),
    local_currency_code                    VARCHAR(3),
    fx_rate_to_chf                         NUMBER(18,8),
    quantity                               NUMBER(9),
    unit_list_price_chf                    NUMBER(18,4),
    unit_selling_price_chf                 NUMBER(18,4),
    gross_revenue_local                    NUMBER(18,2),
    gross_revenue_chf                      NUMBER(18,2),
    discount_amount_chf                    NUMBER(18,2),
    net_revenue_local                      NUMBER(18,2),
    net_revenue_chf                        NUMBER(18,2),
    tax_amount_chf                         NUMBER(18,2),
    cost_of_goods_chf                      NUMBER(18,2),
    gross_margin_chf                       NUMBER(18,2),
    revenue_share_payout_chf               NUMBER(18,2),
    net_margin_after_partner_share_chf     NUMBER(18,2),
    is_return                              NUMBER(1),
    is_loyalty_sale                        NUMBER(1),
    is_promoted_sale                       NUMBER(1),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_sales PRIMARY KEY (sales_line_id)
);

CREATE OR REPLACE TABLE goodretail.fct_inventory_snapshot (
    inventory_snapshot_id                  VARCHAR(40) NOT NULL,
    week_start_date_id                     DATE,
    store_id                               VARCHAR(12),
    product_id                             VARCHAR(12),
    opening_units                          NUMBER(12),
    closing_units                          NUMBER(12),
    avg_units_on_hand                      NUMBER(12,2),
    closing_stock_value_chf                NUMBER(18,2),
    units_received_external                NUMBER(12),
    units_received_internal_transfer       NUMBER(12),
    units_sold                             NUMBER(12),
    units_returned                         NUMBER(12),
    units_shrunk_theft                     NUMBER(12),
    units_shrunk_damage                    NUMBER(12),
    units_expired                          NUMBER(12),
    shrink_value_chf                       NUMBER(18,2),
    stockout_days                          NUMBER(1),
    days_below_reorder_point               NUMBER(1),
    units_on_order                         NUMBER(12),
    reorder_point                          NUMBER(12),
    safety_stock_units                     NUMBER(12),
    units_expiring_30d                     NUMBER(12),
    days_to_nearest_expiry                 NUMBER(5),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_inventory_snapshot PRIMARY KEY (inventory_snapshot_id)
);

CREATE OR REPLACE TABLE goodretail.fct_purchase_order (
    po_line_id                             VARCHAR(20) NOT NULL,
    po_number                              VARCHAR(20),
    order_date_id                          DATE,
    promised_date_id                       DATE,
    received_date_id                       DATE,
    supplier_id                            VARCHAR(12),
    product_id                             VARCHAR(12),
    store_id                               VARCHAR(12),
    order_status                           VARCHAR(20),
    ordered_qty                            NUMBER(12),
    received_qty                           NUMBER(12),
    rejected_qty                           NUMBER(12),
    unit_cost_chf                          NUMBER(18,4),
    order_value_chf                        NUMBER(18,2),
    lead_time_days                         NUMBER(5),
    is_on_time                             NUMBER(1),
    is_complete                            NUMBER(1),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_purchase_order PRIMARY KEY (po_line_id)
);

CREATE OR REPLACE TABLE goodretail.fct_labour_shift (
    shift_id                               VARCHAR(20) NOT NULL,
    shift_date_id                          DATE,
    store_id                               VARCHAR(12),
    employee_id                            VARCHAR(12),
    shift_start_ts                         TIMESTAMP_NTZ,
    shift_end_ts                           TIMESTAMP_NTZ,
    start_hour                             NUMBER(2),
    end_hour                               NUMBER(2),
    shift_type                             VARCHAR(20),
    job_role_at_shift                      VARCHAR(60),
    absence_reason                         VARCHAR(30),
    scheduled_hours                        NUMBER(6,2),
    worked_hours                           NUMBER(6,2),
    overtime_hours                         NUMBER(6,2),
    break_hours                            NUMBER(6,2),
    hourly_rate_chf                        NUMBER(9,2),
    labour_cost_chf                        NUMBER(12,2),
    units_processed                        NUMBER(9),
    transactions_handled                   NUMBER(9),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_labour_shift PRIMARY KEY (shift_id)
);

CREATE OR REPLACE TABLE goodretail.fct_employee_snapshot (
    employee_snapshot_id                   VARCHAR(30) NOT NULL,
    month_end_date_id                      DATE,
    employee_id                            VARCHAR(12),
    job_role                               VARCHAR(60),
    org_function                           VARCHAR(60),
    job_level                              VARCHAR(20),
    home_store_id                          VARCHAR(12),
    is_active_employee                     NUMBER(1),
    is_new_hire                            NUMBER(1),
    is_leaver                              NUMBER(1),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_employee_snapshot PRIMARY KEY (employee_snapshot_id)
);

CREATE OR REPLACE TABLE goodretail.fct_member_snapshot (
    member_snapshot_id                     VARCHAR(30) NOT NULL,
    month_end_date_id                      DATE,
    member_id                              VARCHAR(12),
    tier_id                                VARCHAR(12),
    tier                                   VARCHAR(20),
    previous_tier                          VARCHAR(20),
    previous_tier_rank                     NUMBER(2),
    tier_change_direction                  VARCHAR(10),
    is_active_member                       NUMBER(1),
    is_new_member                          NUMBER(1),
    is_churned_member                      NUMBER(1),
    points_earned_mtd                      NUMBER(12),
    points_redeemed_mtd                    NUMBER(12),
    points_expired_mtd                     NUMBER(12),
    points_balance                         NUMBER(12),
    points_liability_chf                   NUMBER(18,2),
    months_since_last_purchase             NUMBER(4),
    visits_ttm                             NUMBER(9),
    net_revenue_chf_ttm                    NUMBER(18,2),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_member_snapshot PRIMARY KEY (member_snapshot_id)
);

CREATE OR REPLACE TABLE goodretail.fct_points_event (
    points_event_id                        VARCHAR(40) NOT NULL,
    event_date_id                          DATE,
    member_id                              VARCHAR(12),
    store_id                               VARCHAR(12),
    promotion_id                           VARCHAR(12),
    campaign_id                            VARCHAR(12),
    transaction_id                         VARCHAR(20),
    card_id                                VARCHAR(16),
    event_type                             VARCHAR(20),
    points_earned                          NUMBER(12),
    points_redeemed                        NUMBER(12),
    points_expired                         NUMBER(12),
    points_balance_after                   NUMBER(12),
    redemption_value_chf                   NUMBER(18,2),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_points_event PRIMARY KEY (points_event_id)
);

CREATE OR REPLACE TABLE goodretail.fct_campaign_contact (
    campaign_contact_id                    VARCHAR(40) NOT NULL,
    contact_sequence_num                   NUMBER(3),
    contact_date_id                        DATE,
    member_id                              VARCHAR(12),
    campaign_id                            VARCHAR(12),
    was_targeted                           NUMBER(1),
    responded                              NUMBER(1),
    redemptions_attributed                 NUMBER(9),
    incremental_revenue_chf                NUMBER(18,2),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_campaign_contact PRIMARY KEY (campaign_contact_id)
);

CREATE OR REPLACE TABLE goodretail.fct_store_target (
    store_target_id                        VARCHAR(40) NOT NULL,
    month_end_date_id                      DATE,
    store_id                               VARCHAR(12),
    plan_version                           VARCHAR(20),
    is_current_version                     BOOLEAN,
    target_net_revenue_chf                 NUMBER(18,2),
    target_gross_margin_chf                NUMBER(18,2),
    target_units                           NUMBER(12),
    target_transactions                    NUMBER(12),
    target_labour_hours                    NUMBER(12,2),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_store_target PRIMARY KEY (store_target_id)
);

CREATE OR REPLACE TABLE goodretail.fct_store_traffic (
    store_traffic_id                       VARCHAR(30) NOT NULL,
    traffic_date_id                        DATE,
    store_id                               VARCHAR(12),
    hour_of_day                            NUMBER(2),
    daypart                                VARCHAR(20),
    visitor_count                          NUMBER(9),
    transaction_count                      NUMBER(9),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_store_traffic PRIMARY KEY (store_traffic_id)
);

CREATE OR REPLACE TABLE goodretail.fct_production (
    production_order_id                    VARCHAR(20) NOT NULL,
    order_date_id                          DATE,
    planned_completion_date_id             DATE,
    actual_completion_date_id              DATE,
    product_id                             VARCHAR(12),
    supplier_id                            VARCHAR(12),
    store_id                               VARCHAR(12),
    batch_code                             VARCHAR(20),
    order_status                           VARCHAR(20),
    planned_qty                            NUMBER(12),
    produced_qty                           NUMBER(12),
    qc_reject_qty                          NUMBER(12),
    material_cost_chf                      NUMBER(18,2),
    conversion_cost_chf                    NUMBER(18,2),
    unit_cost_chf                          NUMBER(18,4),
    days_late                              NUMBER(5),
    _src_system                            VARCHAR(40),
    _loaded_at                             TIMESTAMP_NTZ NOT NULL,
    _batch_id                              VARCHAR(40),
    CONSTRAINT pk_fct_production PRIMARY KEY (production_order_id)
);

-- Snowflake standard-table PK/UK/FK constraints are informational only.
-- PK/UK declarations remain on the table DDL; foreign-key relationships
-- are governed by DBML and validated in the data-loading pipeline.
