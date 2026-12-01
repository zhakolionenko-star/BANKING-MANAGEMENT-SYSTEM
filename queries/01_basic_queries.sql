-- =========================================================
-- 01. Негізгі сұраныстар: SELECT, DISTINCT, ORDER BY, LIMIT
-- =========================================================

-- 1. Барлық клиенттерді шығару
SELECT * FROM clients;

-- 2. Бірегей (қайталанбайтын) шот мәртебелерін алу (DISTINCT)
SELECT DISTINCT status FROM accounts;

-- 3. Белсенді шоттарды балансы бойынша кему ретімен сұрыптап, алғашқы 3-еуін алу (WHERE + ORDER BY + LIMIT)
SELECT iban, balance, status
FROM accounts
WHERE status = 'Active'
ORDER BY balance DESC
LIMIT 3;
