-- =========================================================
-- 05. CASE WHEN, UPDATE, DELETE, ALTER TABLE, DROP TABLE
-- =========================================================

-- ---- CASE WHEN ----

-- 1. Баланс бойынша клиент сегменті
SELECT account_id, iban, balance,
    CASE
        WHEN balance >= 1500000 THEN 'VIP клиент'
        WHEN balance >= 500000 THEN 'Орташа сегмент'
        ELSE 'Базалық сегмент'
    END AS client_segment
FROM accounts;

-- 2. Несие мәртебесін қазақша көрсету
SELECT loan_id, principal_amount, status,
    CASE
        WHEN status = 'Overdue' THEN 'Мерзімі өткен (Ескерту)'
        WHEN status = 'Active' THEN 'Белсенді'
        ELSE 'Басқа'
    END AS status_kz
FROM loans;

-- 3. Карта мәртебесі бойынша қолжетімділік
SELECT card_id, card_number,
    CASE
        WHEN status = 'Active' THEN 'Қолдануға болады'
        ELSE 'Бұғатталған'
    END AS availability
FROM cards;

-- 4. Транзакция сомасына қарай бонус есептеу
SELECT transaction_id, amount,
    CASE
        WHEN amount >= 300000 THEN amount * 0.02
        WHEN amount >= 100000 THEN amount * 0.01
        ELSE 0
    END AS bonus_amount
FROM transactions;

-- ---- Деректерді басқару (ескерту: деректерді өзгертеді) ----

-- 1. UPDATE (1): Шот балансын жаңарту
UPDATE accounts
SET balance = balance + 50000
WHERE account_id = 3;

-- 2. UPDATE (2): Несие мәртебесін өзгерту
UPDATE loans
SET status = 'Active'
WHERE loan_id = 2;

-- 3. DELETE (1): Қате өткен аударымды өшіру
DELETE FROM transfers
WHERE status = 'Failed';

-- 4. ALTER TABLE (1): clients кестесіне жаңа баған қосу
ALTER TABLE clients
ADD COLUMN birth_date DATE;

-- 5. ALTER TABLE (2): қосылған бағанның атын өзгерту
ALTER TABLE clients
RENAME COLUMN birth_date TO dob;

-- 6. DROP TABLE (1): Тестілік кесте құрып, оны өшіру
CREATE TABLE temp_test_table (
    id SERIAL PRIMARY KEY,
    note VARCHAR(50)
);

DROP TABLE temp_test_table;
