-- Data Governance: Referential Integrity Check
-- Objective: Identify mortgages without a matching collateral record.
-- Dataset: Synthetic mortgage and collateral data.

SELECT
    m.mortgage_id
,   m.customer_id
,   m.collateral_id
,   c.property_value
FROM mortgages m
LEFT JOIN collateral c
    ON c.collateral_id = m.collateral_id
WHERE c.collateral_id IS NULL
;
