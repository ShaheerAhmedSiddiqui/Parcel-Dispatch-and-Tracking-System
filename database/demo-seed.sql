-- ParcelTrack demo-only pricing configuration.
-- These values are synthetic examples for local academic demonstration.
-- They are NOT approved courier tariffs or production prices.
-- Run after database/schema.sql and database/seed.sql.
--
-- INSERT IGNORE preserves any pricing rule already configured for a delivery
-- type. Review/replace these values with formally approved project rates
-- before presenting them as official charges.

USE parcel_db;

INSERT IGNORE INTO pricing_rules
    (delivery_type, base_charge, per_kg_rate, per_km_rate)
VALUES
    ('STANDARD', 100.00, 10.00, 3.00),
    ('EXPRESS', 150.00, 15.00, 5.00),
    ('SAME_DAY', 200.00, 20.00, 8.00);
