-- =========================================================
-- 02. Сүзу: WHERE, AND, OR, NOT, BETWEEN, IN, LIKE
-- =========================================================

-- 4. Көп шартты сүзу: балансы 500 000-нан жоғары және мәртебесі 'Active' шоттар (AND)
SELECT account_id, iban, balance
FROM accounts
WHERE balance > 500000 AND status = 'Active';

-- 5. Көп шартты сүзу: мәртебесі 'Overdue' немесе 'Blocked' несиелер (OR + NOT)
SELECT loan_id, client_id, principal_amount, status
FROM loans
WHERE status = 'Overdue' OR NOT status = 'Closed';

-- 6. Сомасы 100 000 мен 1 000 000 аралығындағы несиелер (BETWEEN)
SELECT loan_id, principal_amount
FROM loans
WHERE principal_amount BETWEEN 100000 AND 1000000;

-- 7. Белгілі бір валюта ID-лері бойынша шоттар (IN)
SELECT account_id, currency_id, balance
FROM accounts
WHERE currency_id IN (1, 2);

-- 8. Тегі «ов» немесе «ева»-мен аяқталатын клиенттер (LIKE)
SELECT first_name, last_name, phone
FROM clients
WHERE last_name LIKE '%ов' OR last_name LIKE '%ева';
