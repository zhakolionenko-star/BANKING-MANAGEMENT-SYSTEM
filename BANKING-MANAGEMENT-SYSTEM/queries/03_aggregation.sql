-- =========================================================
-- 03. Агрегаттау, GROUP BY және HAVING
-- =========================================================

-- ---- Агрегаттық функциялар ----

-- 1. Жалпы клиенттер саны (COUNT)
SELECT COUNT(*) AS total_clients FROM clients;

-- 2. Шоттардағы қаражаттың жалпы сомасы (SUM)
SELECT SUM(balance) AS total_balance FROM accounts;

-- 3. Шоттардың орташа балансы (AVG)
SELECT AVG(balance) AS avg_balance FROM accounts;

-- 4. Ең аз несие сомасы (MIN)
SELECT MIN(principal_amount) AS min_loan FROM loans;

-- 5. Ең көп депозит сомасы (MAX)
SELECT MAX(amount) AS max_deposit FROM deposits;

-- ---- GROUP BY + HAVING ----

-- 1. Мәртебе бойынша шоттар саны (GROUP BY + HAVING)
SELECT status, COUNT(*) AS cnt
FROM accounts
WHERE balance > 0
GROUP BY status
HAVING COUNT(*) >= 1;

-- 2. Валюта бойынша орташа баланс (GROUP BY + HAVING)
SELECT currency_id, AVG(balance) AS avg_bal
FROM accounts
WHERE status = 'Active'
GROUP BY currency_id
HAVING AVG(balance) > 1000;

-- 3. Филиал бойынша клиенттер саны (GROUP BY + HAVING)
SELECT branch_id, COUNT(*) AS client_cnt
FROM clients
WHERE registration_date >= '2024-01-01'
GROUP BY branch_id
HAVING COUNT(*) >= 1;

-- 4. Несие мәртебесі бойынша жалпы сома (GROUP BY + HAVING)
SELECT status, SUM(principal_amount) AS total_loan
FROM loans
WHERE principal_amount > 500000
GROUP BY status
HAVING SUM(principal_amount) >= 1000000;

-- 5. Транзакция мәртебесі бойынша сомалар қосындысы (GROUP BY + HAVING)
SELECT status, SUM(amount) AS total_tx
FROM transactions
WHERE amount > 10000
GROUP BY status
HAVING SUM(amount) > 20000;
