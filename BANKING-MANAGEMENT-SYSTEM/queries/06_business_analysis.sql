-- =========================================================
-- 06. Бизнес-талдау сұраныстары
-- =========================================================

-- 1. Әр клиенттің шоттарындағы жалпы қалдық (валюта бойынша бөлек)
SELECT c.first_name, c.last_name, cur.currency_code, SUM(a.balance) AS total_balance
FROM clients c
JOIN accounts a ON c.client_id = a.client_id
JOIN currencies cur ON a.currency_id = cur.currency_id
GROUP BY c.client_id, c.first_name, c.last_name, cur.currency_code
ORDER BY total_balance DESC;

-- 2. Филиал бойынша клиенттер саны және шоттардағы жалпы қалдық
SELECT b.branch_name,
       COUNT(DISTINCT c.client_id) AS clients_count,
       COALESCE(SUM(a.balance), 0) AS total_balance
FROM branches b
LEFT JOIN clients c ON b.branch_id = c.branch_id
LEFT JOIN accounts a ON c.client_id = a.client_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_balance DESC;

-- 3. Несие бойынша төленген сома мен қалған борыш (негізгі борыш - төленгені)
SELECT c.first_name, c.last_name, l.loan_id, l.principal_amount,
       COALESCE(SUM(lp.amount), 0) AS paid_total,
       l.principal_amount - COALESCE(SUM(lp.amount), 0) AS remaining_debt,
       l.status
FROM loans l
JOIN clients c ON l.client_id = c.client_id
LEFT JOIN loan_payments lp ON l.loan_id = lp.loan_id
GROUP BY c.first_name, c.last_name, l.loan_id, l.principal_amount, l.status
ORDER BY remaining_debt DESC;

-- 4. Несиесі де, депозиті де бар клиенттер
SELECT c.first_name, c.last_name
FROM clients c
WHERE EXISTS (SELECT 1 FROM loans l WHERE l.client_id = c.client_id)
  AND EXISTS (SELECT 1 FROM deposits d WHERE d.client_id = c.client_id);

-- 5. Транзакция түрлері бойынша операциялар саны мен жалпы сома
SELECT tt.type_name, tt.direction, COUNT(*) AS tx_count, SUM(t.amount) AS total_amount
FROM transactions t
JOIN transaction_types tt ON t.transaction_type_id = tt.transaction_type_id
GROUP BY tt.type_name, tt.direction
ORDER BY total_amount DESC;

-- 6. Сәтті өткен аударымдар: жіберуші мен алушы клиенттер
SELECT cf.last_name AS sender, ct.last_name AS receiver, tr.amount, tr.transfer_date
FROM transfers tr
JOIN accounts a_from ON tr.from_account_id = a_from.account_id
JOIN clients cf ON a_from.client_id = cf.client_id
JOIN accounts a_to ON tr.to_account_id = a_to.account_id
JOIN clients ct ON a_to.client_id = ct.client_id
WHERE tr.status = 'Completed'
ORDER BY tr.transfer_date;

-- 7. Бұғатталған картасы бар клиенттер
SELECT c.first_name, c.last_name, cd.card_number
FROM cards cd
JOIN accounts a ON cd.account_id = a.account_id
JOIN clients c ON a.client_id = c.client_id
WHERE cd.status = 'Blocked';
