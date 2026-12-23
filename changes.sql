-- Berlin written three ways in customers.city
BEGIN;
UPDATE customers SET city = 'Berlin' WHERE lower(btrim(city)) IN ('berlin', 'berlín') AND city <> 'Berlin';
COMMIT;

-- Closed tickets with no resolved_minutes: filled with the whole minutes from opened_at to closed_at
BEGIN;
UPDATE tickets SET resolved_minutes = floor(extract(epoch FROM closed_at - opened_at) / 60) WHERE closed_at IS NOT NULL AND resolved_minutes IS NULL;
COMMIT;

-- Tickets closed before they opened
BEGIN;
UPDATE tickets SET closed_at = opened_at + resolved_minutes * interval '1 minute' WHERE closed_at < opened_at;
COMMIT;