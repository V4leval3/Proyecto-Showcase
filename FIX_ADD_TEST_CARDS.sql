-- Add a test_card column and populate with Stripe test card numbers for simulation
ALTER TABLE proyectos ADD COLUMN IF NOT EXISTS test_card VARCHAR(64);

-- A set of common Stripe test card numbers (for simulation only)
-- 4242 is a successful card
-- 4000000000003220  (requires authentication)
-- 4000002500003155  (declined)

UPDATE proyectos SET test_card = '4242424242424242' WHERE id IN (1,3,5,8,13);
UPDATE proyectos SET test_card = '4000002500003155' WHERE id IN (2,6,10);
UPDATE proyectos SET test_card = '4000008260003178' WHERE id IN (4,7,9);
UPDATE proyectos SET test_card = '4000002760003184' WHERE id IN (11,12);
UPDATE proyectos SET test_card = '4242424242424242' WHERE id IN (14,15,16);

-- Verify
SELECT id, nombre, test_card FROM proyectos ORDER BY id;
