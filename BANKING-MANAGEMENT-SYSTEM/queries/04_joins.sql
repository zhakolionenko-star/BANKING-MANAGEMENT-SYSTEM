-- =========================================================
-- 04. Реляциялық JOIN сұраныстары
-- =========================================================

-- 1. INNER JOIN: Клиенттер мен олардың шоттары
SELECT c.first_name, c.last_name, a.iban, a.balance
FROM clients c
INNER JOIN accounts a ON c.client_id = a.client_id;

-- 2. LEFT JOIN: Барлық клиенттер және олардың несиелері (несиесі жоқтары да шығады)
SELECT c.first_name, c.last_name, l.principal_amount, l.status
FROM clients c
LEFT JOIN loans l ON c.client_id = l.client_id;

-- 3. RIGHT JOIN: Барлық шоттар және оларға бекітілген карталар
SELECT c.card_number, c.status AS card_status, a.iban
FROM cards c
RIGHT JOIN accounts a ON c.account_id = a.account_id;

-- 4. FULL OUTER JOIN (PostgreSQL-де тікелей FULL OUTER JOIN қолданылады, қажет болса UNION-мен де жазуға болады)
SELECT c.client_id, c.first_name, d.amount AS deposit_amount
FROM clients c
FULL OUTER JOIN deposits d ON c.client_id = d.client_id;

-- Егер міндетті түрде FULL OUTER JOIN (UNION) түрінде көрсету керек болса:
SELECT c.first_name, d.amount
FROM clients c LEFT JOIN deposits d ON c.client_id = d.client_id
UNION
SELECT c.first_name, d.amount
FROM clients c RIGHT JOIN deposits d ON c.client_id = d.client_id;

-- 5. 3 кесте (JOIN): Клиент + Шот + Валюта атауы
SELECT c.first_name, c.last_name, a.iban, cur.currency_code
FROM clients c
JOIN accounts a ON c.client_id = a.client_id
JOIN currencies cur ON a.currency_id = cur.currency_id;

-- 6. 3 кесте (JOIN): Клиент + Филиал + Шот
SELECT c.first_name, b.branch_name, a.balance
FROM clients c
JOIN branches b ON c.branch_id = b.branch_id
JOIN accounts a ON c.client_id = a.client_id;

-- 7. 4 кесте (JOIN): Клиент + Шот + Транзакция + Транзакция түрі
SELECT c.last_name, a.iban, tt.type_name, t.amount
FROM clients c
JOIN accounts a ON c.client_id = a.client_id
JOIN transactions t ON a.account_id = t.account_id
JOIN transaction_types tt ON t.transaction_type_id = tt.transaction_type_id;

-- 8. JOIN: Несиелер және несие төлемдері
SELECT l.loan_id, l.principal_amount, lp.payment_date, lp.amount AS paid_amount
FROM loans l
LEFT JOIN loan_payments lp ON l.loan_id = lp.loan_id;
