# CloudByte handover

The eleven tables of `cloudbyte`, one heading each, in the order `schema.sql` declares them: every column, what it holds, and the query that proved it. I hold Half B, the support desk, and map the three tables both halves share and my own four; the other half's four carry their heading and one line that names their half.

## staff

_12 rows._

| column       | what it holds                                                                         | the query that proved it                                                                          |
| ------------ | ------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| `username`   | the name of each staff member: 12 rows, 12 different names, so no two staff share one | `SELECT count(\*) as total_user_count, count(DISTINCT username) as unique_user_count FROM staff;` |
| `department` | the team a staff member works in: Engineering 4, Marketing 3, Operations 5            | `SELECT department, count(\*) FROM staff GROUP BY department ORDER BY department;`                |
| `started_on` | the day the staff member joined, from 2020-02-03 to 2024-07-15                        | `SELECT min(started_on) as first_date , max(started_on) as last_date, count(\*) FROM staff s;`    |

## customers

_43 rows._

| column            | what it holds                                                                                         | the query that proved it                                                                                                                            |
| ----------------- | ----------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| `customer_id`     | a number for each customer, from 1 to 43, on all 43 rows                                              | `SELECT min(customer_id) AS first_id, max(customer_id) AS last_id, count(\*) AS total, count(DISTINCT customer_id) AS distinct_ids FROM customers;` |
| `company_name`    | the customer's company name, written out, such as Acme GmbH and Brandt Logistik                       | `SELECT company_name FROM customers ORDER BY customer_id;`                                                                                          |
| `city`            | the city of the customer, 28 different values over the 43 rows,city sometimes spelt more than one way | `SELECT city, count(\*) FROM customers GROUP BY city ORDER BY city;`                                                                                |
| `country`         | a two-letter country code: AT 1, CH 1, DE 40, SE 1                                                    | `SELECT country, count(\*) FROM customers GROUP BY country ORDER BY country;`                                                                       |
| `signed_on`       | the date the customer signed up, from 2023-01-17 to 2025-04-08                                        | `SELECT min(signed_on), max(signed_on), count(\*) FROM customers;`                                                                                  |
| `plan`            | the plan the customer is on: basic 16, enterprise 9, standard 18                                      | `SELECT plan, count(\*) FROM customers GROUP BY plan ORDER BY plan;`                                                                                |
| `status`          | whether the customer is still a customer: active 38, churned 5                                        | `SELECT status, count(\*) FROM customers GROUP BY status ORDER BY status;`                                                                          |
| `contact_1_email` | the email address of the customer's first contact, filled on 41 of the 43 rows                        | `SELECT count(\*) AS total_customers, count(contact_1_email) AS c1_filled FROM customers;`                                                          |
| `contact_2_email` | the email address of a second contact, filled on 29 of the 43 rows                                    | `SELECT count(\*) AS total_customers, count(contact_2_email) AS c2_filled FROM customers;`                                                          |
| `contact_3_email` | the email address of a second contact, filled on 2 of the 43 rows                                     | `SELECT count(\*) AS total_customers, count(contact_3_email) AS c3_filled FROM customers;`                                                          |

## pricing

_5 rows._

| column          | what it holds                                                                              | the query that proved it                                                                               |
| --------------- | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ |
| `instance_type` | the five types of instance, one row each: cb.gpu, cb.large, cb.medium, cb.small, cb.xlarge | `SELECT p.instance_type , count(\*) FROM pricing p GROUP BY p.instance_type ORDER BY p.instance_type;` |
| `rate_eur_hour` | what one hour of the type costs in euros, from 0.024 to 0.740                              | `SELECT min(p.rate_eur_hour), max(p.rate_eur_hour ), count(\*) FROM pricing p;`                        |

## instances

_404 rows._

| column | what it holds | the query that proved it |
| ------ | ------------- | ------------------------ |
|        |               |                          |

## usage_daily

_180660 rows._

| column | what it holds | the query that proved it |
| ------ | ------------- | ------------------------ |

## invoices

_854 rows._

| column | what it holds | the query that proved it |
| ------ | ------------- | ------------------------ |

## invoice_lines

_3811 rows._

| column | what it holds | the query that proved it |
| ------ | ------------- | ------------------------ |

## contacts

_87 rows._

| column         | what it holds                                                                                 | the query that proved it                                                                                                                                |
| -------------- | --------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `contact_id`   | a number for each contact, from 701 to 787, on all 87 rows                                    | `SELECT min(c.contact_id) AS first_id, max(c.contact_id) AS last_id, count(\*) AS total, count(DISTINCT c.contact_id) AS distinct_ids FROM contacts c;` |
| `customer_ref` | a customer number, from 1 to 41                                                               | `SELECT min(customer_ref), max(customer_ref), count(\*) FROM contacts;`                                                                                 |
| `full_name`    | the contact's first and last name, such as Lars Fricke                                        | `SELECT c.full_name, c.email FROM contacts c ORDER BY c.contact_id;`                                                                                    |
| `email`        | the contact's email address, at the company's own domain such as lars.fricke@acmegmbh.example | `SELECT c.full_name, c.email FROM contacts c ORDER BY c.contact_id;`                                                                                    |
| `role`         | what the contact deals with: admin 29, billing 29, technical 29                               | `SELECT c.role , count(\*) FROM contacts c GROUP BY c.role ORDER BY c.role;`                                                                            |

## tickets

_925 rows._

| column             | what it holds                                                                                       | the query that proved it                                                                                                                                                                       |
| ------------------ | --------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `ticket_id`        | a number for each ticket, from 3001 to 3925, on all 925 rows                                        | `SELECT min(t.ticket_id) AS first_id, max(t.ticket_id) AS last_id, count(\*) AS total FROM tickets t;`                                                                                         |
| `customer_ref`     | a customer number, from 1 to 46                                                                     | `SELECT min(t.customer_ref), max(t.customer_ref), count(\*) FROM tickets t;`                                                                                                                   |
| `category`         | tikcet is about: access, billing, network, performance, storage                                     | `SELECT t.category, count(\*) FROM tickets t GROUP BY t.category ORDER BY t.category;`                                                                                                         |
| `st_flag_2`        |                                                                                                     | `SELECT t.st_flag_2, count(\*), min(t.resolved_minutes), max(t.resolved_minutes) FROM tickets t GROUP BY t.st_flag_2 ORDER BY t.st_flag_2;`                                                    |
| `opened_at`        | date and time ticket was opened from 2024-01-02 to 2025-12-31                                       | `SELECT min(t.opened_at), max(t.opened_at),count(\*) FROM tickets t;`                                                                                                                          |
| `closed_at`        | date and time ticket was closed from 2024-01-03 to 2025-12-29                                       | `SELECT min(t.closed_at), max(t.closed_at),count(\*) FROM tickets t;`                                                                                                                          |
| `resolved_minutes` | ticket resolved time, filled on 751 of the 925 rows                                                 | `SELECT count(\*) as total_tickets, count(t.resolved_minutes) total_resolved_ticket, min(t.resolved_minutes) as min_resolve_time, max(t.resolved_minutes) as max_resolve_time FROM tickets t;` |
| `assigned_to`      | the member of staff the ticket is assigned to: the twelve usernames in staff, 69 to 88 tickets each | `SELECT t.assigned_to , count(\*) FROM tickets t GROUP BY t.assigned_to ORDER BY t.assigned_to;`                                                                                               |

## ticket_notes

_3246 rows._

| column      | what it holds                                                                                         | the query that proved it                                                                                             |
| ----------- | ----------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `note_id`   | a number for each note, from 40001 to 43246, on all 3246 rows                                         | `SELECT min(tn.note_id) AS first_id, max(tn.note_id) AS last_id, count(\*) AS total FROM ticket_notes tn ;`          |
| `ticket_id` | the ticket the note is on, from 3001 to 3925, the same range as tickets.ticket_id                     | `SELECT min(tn.ticket_id), max(tn.ticket_id), count(\*) FROM ticket_notes tn;`                                       |
| `author`    | the member of staff who wrote the note: the twelve usernames in staff, 238 to 300 notes each          | `SELECT tn.author, count(\*) FROM ticket_notes tn GROUP BY tn.author ORDER BY tn.author;`                            |
| `note_at`   | the date and time the note was written, from 2024-01-03 09:14:00 to 2026-01-02 13:22:00               | `SELECT min(tn.note_at) as first_note, max(tn.note_at) as last_note, count(\*) as total_notes FROM ticket_notes tn;` |
| `body`      | the note's text: eight short stock sentences, 372 to 442 times each, such as Waiting on the customer. | `SELECT tn.body, count(\*) FROM ticket_notes tn GROUP BY tn.body ORDER BY tn.body;`                                  |

## portal_hits

_135877 rows._

| column         | what it holds                                                                   | the query that proved it                                                                                                      |
| -------------- | ------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| `hit_id`       | a number for each visit, from 1 to 135877, on all 135877 rows                   | `SELECT min(ph.hit_id) AS first_hit_id, max(ph.hit_id) AS last_hit_id, count(\*) as total_hits FROM portal_hits ph ;`         |
| `customer_ref` | a customer number, from 1 to 41                                                 | `SELECT min(ph.customer_ref) AS min_customer_ref, max(ph.customer_ref) AS max_customer_ref , count(\*) FROM portal_hits ph ;` |
| `contact_ref`  | the contact who visited, from 701 to 787, the same range as contacts.contact_id | `SELECT min(ph.contact_ref) AS min_contact_ref, max(ph.contact_ref) AS max_contact_ref , count(\*) FROM portal_hits ph ;`     |
| `hit_at`       | the date and time of the visit, from 2024-01-01 06:02:53 to 2025-11-28 20:57:12 | `SELECT min(ph.hit_at) AS start_hit_at, max(ph.hit_at) AS end_hit_at , count(\*) FROM portal_hits ph ;`                       |
| `path`         | the page of the portal visited: ten paths, 13388 to 13811 visits each           | `SELECT ph."path", count(\*) FROM portal_hits ph GROUP BY ph."path" ORDER BY ph."path";`                                      |
| `status_code`  | the HTTP status the portal answered with: 200 122419, 404 6636, 500 6822        | `SELECT ph.status_code, count(\*) FROM portal_hits ph GROUP BY ph.status_code ORDER BY ph.status_code;`                       |
| `duration_ms`  | how long the portal took to answer, in milliseconds, from 12 to 2400            | `SELECT min(ph.duration_ms) AS min_time_duration, max(ph.duration_ms) AS max_time_duration , count(\*) FROM portal_hits ph ;` |

## Relationships

| relationship                                         | rows with no match | the query that counted them                                                                                                                 |
| ---------------------------------------------------- | ------------------ | ------------------------------------------------------------------------------------------------------------------------------------------- |
| `contacts.customer_ref` → `customers.customer_id`    | 0                  | `SELECT count(*) AS orphan_contacts FROM contacts ct LEFT JOIN customers c ON c.customer_id = ct.customer_ref WHERE c.customer_id IS NULL;` |
| `tickets.customer_ref` → `customers.customer_id`     | 6                  | `SELECT count(*) AS orphan_tickets FROM tickets t LEFT JOIN customers c ON c.customer_id = t.customer_ref WHERE c.customer_id IS NULL;`     |
| `ticket_notes.ticket_id` → `tickets.ticket_id`       | 0                  | `SELECT count(*) AS orphan_notes FROM ticket_notes n LEFT JOIN tickets t ON t.ticket_id = n.ticket_id WHERE t.ticket_id IS NULL;`           |
| `portal_hits.customer_ref` → `customers.customer_id` | 0                  | `SELECT count(*) AS orphan_hits FROM portal_hits h LEFT JOIN customers c ON c.customer_id = h.customer_ref WHERE c.customer_id IS NULL;`    |
| `portal_hits.contact_ref` → `contacts.contact_id`    | 0                  | `SELECT count(*) AS orphan_hits FROM portal_hits h LEFT JOIN contacts ct ON ct.contact_id = h.contact_ref WHERE ct.contact_id IS NULL;`     |

```sql
ALTER TABLE tickets ADD CONSTRAINT fk_ticket_customer
FOREIGN KEY (customer_ref) REFERENCES customers (customer_id);
```

```text
ERROR:  insert or update on table "tickets" violates foreign key constraint "fk_ticket_customer"
DETAIL:  Key (customer_ref)=(44) is not present in table "customers".
```

```sql
SELECT t.ticket_id, t.customer_ref FROM tickets t WHERE t.customer_ref = 44;
```

Result:

```text
 ticket_id | customer_ref
-----------+--------------
      3920 |           44
      3921 |           44
(2 rows)
```

## Corrections

| Fault                                                                                                                                                                                                                                                           | Finding query                                                                                                                            | Count | Check result |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- | ----- | ------------ |
| Berlin written three ways in `customers.city`                                                                                                                                                                                                                   | `SELECT count(*) AS rows_to_fix FROM customers WHERE lower(btrim(city)) IN ('berlin', 'berlín') AND city <> 'Berlin';`                   | 3     | 0            |
| 103 closed tickets had no `resolved_minutes`, though their `opened_at` and `closed_at` give the duration                                                                                                                                                        | `SELECT count(*) AS rows_to_fix FROM tickets WHERE closed_at IS NOT NULL AND resolved_minutes IS NULL;`                                  | 103   | 0            |
| 2 tickets closed before they opened: `closed_at` was exactly 5 hours earlier than `opened_at`; rebuilt from `opened_at` plus `resolved_minutes`                                                                                                                 | `SELECT count(*) AS rows_to_fix FROM tickets WHERE closed_at < opened_at;`                                                               | 2     | 0            |
| Acme GmbH was listed twice in `customers` (ids 1 and 41); the 16 instances, 24 invoices, 3 contacts, 31 tickets and 3780 portal hits of 41 moved to 1, then 41 was deleted, removing its `contact_1_email` anke@acmegmbh.example, which no other row held       | `SELECT lower(btrim(company_name)) AS company, count(*) AS rows FROM customers GROUP BY lower(btrim(company_name)) HAVING count(*) > 1;` | 1     | 0 rows       |
| 5 people had two rows each in `contacts` (same `customer_ref` and `full_name`); for each pair the row with more portal hits was kept (760, 785, 733, 714, 766), the hits of 759 and 767 moved to it, and the duplicates 759, 786, 734, 715 and 767 were deleted | `SELECT customer_ref, full_name, count(*) AS rows FROM contacts GROUP BY customer_ref, full_name HAVING count(*) > 1;`                   | 5     | 0 rows       |
| 2 test accounts in `customers` (ids 42, 43: zz_test_account, TEST-Account) were deleted, with every row they owned: 4 instances, 44 invoices, 0 contacts, 4 tickets, 0 portal hits, 2136 usage rows, 75 invoice lines and 15 ticket notes                       | `SELECT customer_id, company_name FROM customers WHERE company_name ILIKE '%test%' ORDER BY customer_id;`                                | 2     | 0 rows       |
| 6 tickets referenced customers that don't exist (customer_ref 44, 45, 46); deleted with their 23 ticket notes                                                                                                                                                   | `SELECT count(*) AS orphan_tickets FROM tickets t LEFT JOIN customers c ON c.customer_id = t.customer_ref WHERE c.customer_id IS NULL;`  | 6     | 0            |
