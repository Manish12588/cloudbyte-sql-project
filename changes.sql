-- Berlin written three ways in customers.city
BEGIN;
UPDATE customers SET city = 'Berlin' WHERE lower(btrim(city)) IN ('berlin', 'berlín') AND city <> 'Berlin';
COMMIT;