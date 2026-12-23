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

-- Acme GmbH listed twice in customers: references moved from copy 41 to 1, copy deleted
BEGIN;
UPDATE instances SET customer_ref = 1 WHERE customer_ref = 41;
UPDATE invoices SET customer_ref = 1 WHERE customer_ref = 41;
UPDATE contacts SET customer_ref = 1 WHERE customer_ref = 41;
UPDATE tickets SET customer_ref = 1 WHERE customer_ref = 41;
UPDATE portal_hits SET customer_ref = 1 WHERE customer_ref = 41;
DELETE FROM customers WHERE customer_id = 41;
COMMIT;

-- Remove row Loaded twice
BEGIN;
UPDATE portal_hits SET contact_ref = 760 WHERE contact_ref = 759;
UPDATE portal_hits SET contact_ref = 785 WHERE contact_ref = 786;
UPDATE portal_hits SET contact_ref = 733 WHERE contact_ref = 734;
UPDATE portal_hits SET contact_ref = 714 WHERE contact_ref = 715;
UPDATE portal_hits SET contact_ref = 766 WHERE contact_ref = 767;
DELETE FROM contacts WHERE contact_id IN (759, 786, 734, 715, 767);

--Remove Test Accounts
BEGIN;
DELETE FROM usage_daily WHERE instance_id IN (SELECT instance_id FROM instances WHERE customer_ref IN (42,43));
DELETE FROM invoice_lines WHERE invoice_id IN (SELECT invoice_id FROM invoices WHERE customer_ref IN (42,43));
DELETE FROM ticket_notes WHERE ticket_id IN (SELECT ticket_id FROM tickets WHERE customer_ref IN (42,43));
DELETE FROM instances WHERE customer_ref IN (42,43);
DELETE FROM invoices WHERE customer_ref IN (42,43);
DELETE FROM contacts WHERE customer_ref IN (42,43);
DELETE FROM tickets WHERE customer_ref IN (42,43);
DELETE FROM portal_hits WHERE customer_ref IN (42,43);
DELETE FROM customers WHERE customer_id IN (42,43);
COMMIT;

--Remove Rows with no customer
BEGIN;
DELETE FROM ticket_notes WHERE ticket_id IN (SELECT t.ticket_id FROM tickets t LEFT JOIN customers c ON c.customer_id = t.customer_ref WHERE c.customer_id IS NULL);
DELETE FROM tickets WHERE ticket_id IN (SELECT t.ticket_id FROM tickets t LEFT JOIN customers c ON c.customer_id = t.customer_ref WHERE c.customer_id IS NULL);
COMMIT;