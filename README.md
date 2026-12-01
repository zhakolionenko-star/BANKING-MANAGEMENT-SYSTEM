# Banking Management System

Банк басқару жүйесінің дерекқоры (PostgreSQL): 15 кесте, тест деректері және SQL сұраныстары.

## Жоба құрылымы

```
BANKING-MANAGEMENT-SYSTEM/
├── database/
│   ├── 01_schema.sql              # Кестелерді құру (CREATE TABLE)
│   └── 02_data.sql                # Тест деректері (INSERT)
├── queries/
│   ├── 01_basic_queries.sql       # SELECT, DISTINCT, ORDER BY, LIMIT
│   ├── 02_filtering.sql           # WHERE, AND, OR, NOT, BETWEEN, IN, LIKE
│   ├── 03_aggregation.sql         # COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING
│   ├── 04_joins.sql               # INNER / LEFT / RIGHT / FULL JOIN
│   ├── 05_case_update_delete.sql  # CASE WHEN, UPDATE, DELETE, ALTER, DROP
│   └── 06_business_analysis.sql   # Бизнес-талдау сұраныстары
├── docs/                          # ER диаграмма, кестелер сипаттамасы
├── presentation/                  # Презентация
├── results/                       # Сұраныстар нәтижесінің скриншоттары
└── README.md
```

## Дерекқор

Кестелер: `currencies`, `branches`, `clients`, `account_types`, `accounts`, `cards`,
`transaction_types`, `transactions`, `transfers`, `loans`, `loan_payments`,
`deposit_types`, `deposits`, `fees`, `payments`.

Толық сипаттама мен ER диаграмма: [docs/database_description.md](docs/database_description.md)

## Іске қосу

1. PostgreSQL-де жаңа дерекқор құрыңыз (мысалы `banking`).
2. Файлдарды ретімен орындаңыз:

```bash
psql -U postgres -d banking -f database/01_schema.sql
psql -U postgres -d banking -f database/02_data.sql
psql -U postgres -d banking -f queries/01_basic_queries.sql
# ... қалған сұраныс файлдары
```

> `queries/05_case_update_delete.sql` файлының екінші жартысы деректерді өзгертеді (UPDATE, DELETE, ALTER, DROP), сондықтан оны соңғы болып орындаңыз.
