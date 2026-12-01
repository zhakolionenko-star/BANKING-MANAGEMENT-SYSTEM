# Дерекқор сипаттамасы

## ER диаграмма

```mermaid
erDiagram
    BRANCHES ||--o{ CLIENTS : "филиалға тіркелген"
    BRANCHES ||--o{ ACCOUNTS : "шот ашылған"
    CLIENTS ||--o{ ACCOUNTS : "иелік етеді"
    CLIENTS ||--o{ LOANS : "алады"
    CLIENTS ||--o{ DEPOSITS : "салады"
    ACCOUNT_TYPES ||--o{ ACCOUNTS : "түрі"
    CURRENCIES ||--o{ ACCOUNTS : "валютасы"
    ACCOUNTS ||--o{ CARDS : "бекітілген"
    ACCOUNTS ||--o{ TRANSACTIONS : "операциялар"
    CARDS |o--o{ TRANSACTIONS : "карта арқылы"
    TRANSACTION_TYPES ||--o{ TRANSACTIONS : "түрі"
    ACCOUNTS ||--o{ TRANSFERS : "жіберуші"
    ACCOUNTS ||--o{ TRANSFERS : "алушы"
    ACCOUNTS ||--o{ LOANS : "несие шоты"
    LOANS ||--o{ LOAN_PAYMENTS : "төлемдер"
    DEPOSIT_TYPES ||--o{ DEPOSITS : "түрі"
    ACCOUNTS ||--o{ DEPOSITS : "депозит шоты"
    ACCOUNTS ||--o{ PAYMENTS : "төлем"
    FEES |o--o{ PAYMENTS : "комиссия"
```

## Кестелер

| Кесте | Мазмұны |
|-------|---------|
| `currencies` | Валюталар (KZT, USD, EUR) |
| `branches` | Банк филиалдары |
| `clients` | Клиенттер (ЖСН, байланыс, филиал) |
| `account_types` | Шот түрлері (ағымдағы, карталық, жинақ) |
| `accounts` | Банк шоттары (IBAN, баланс, мәртебе) |
| `cards` | Банк карталары |
| `transaction_types` | Транзакция түрлері (IN / OUT бағыты) |
| `transactions` | Шот бойынша операциялар |
| `transfers` | Шоттар арасындағы аударымдар |
| `loans` | Несиелер |
| `loan_payments` | Несие бойынша төлемдер |
| `deposit_types` | Депозит түрлері (пайыз, мерзім) |
| `deposits` | Клиенттердің депозиттері |
| `fees` | Комиссиялар |
| `payments` | Қызмет төлемдері |

## Негізгі байланыстар

- Бір филиалда көп клиент, бір клиентте көп шот бар.
- Бір шотқа бірнеше карта бекітілуі мүмкін.
- Транзакция шотқа жатады, ал картасы міндетті емес (`card_id` бос болуы мүмкін).
- Аударымда екі шот көрсетіледі: жіберуші (`from_account_id`) және алушы (`to_account_id`).
- Бір несиеде көп төлем болуы мүмкін.
