-- =========================================================
-- КЕСТЕЛЕРДІ ҚҰРУ (BANKING MANAGEMENT SYSTEM)
-- =========================================================

CREATE TABLE currencies (
    currency_id SERIAL PRIMARY KEY,
    currency_code VARCHAR(10) NOT NULL UNIQUE,
    currency_name VARCHAR(80) NOT NULL,
    symbol VARCHAR(10)
);

CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(120) NOT NULL,
    city VARCHAR(100) NOT NULL,
    address VARCHAR(200),
    phone VARCHAR(30)
);

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    iin VARCHAR(12) NOT NULL UNIQUE,
    email VARCHAR(150),
    phone VARCHAR(30),
    branch_id INTEGER NOT NULL,
    registration_date DATE NOT NULL,

    CONSTRAINT fk_client_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);

CREATE TABLE account_types (
    account_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    branch_id INTEGER NOT NULL,
    account_type_id INTEGER NOT NULL,
    currency_id INTEGER NOT NULL,
    iban VARCHAR(34) NOT NULL UNIQUE,
    balance NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    status VARCHAR(30) NOT NULL DEFAULT 'Active',
    opened_date DATE NOT NULL,

    CONSTRAINT fk_account_client
        FOREIGN KEY (client_id)
        REFERENCES clients(client_id),

    CONSTRAINT fk_account_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id),

    CONSTRAINT fk_account_type
        FOREIGN KEY (account_type_id)
        REFERENCES account_types(account_type_id),

    CONSTRAINT fk_account_currency
        FOREIGN KEY (currency_id)
        REFERENCES currencies(currency_id)
);

CREATE TABLE cards (
    card_id SERIAL PRIMARY KEY,
    account_id INTEGER NOT NULL,
    card_number VARCHAR(19) NOT NULL UNIQUE,
    card_type VARCHAR(30) NOT NULL,
    expiry_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Active',

    CONSTRAINT fk_card_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);

CREATE TABLE transaction_types (
    transaction_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL,
    direction VARCHAR(10) NOT NULL -- 'IN' немесе 'OUT'
);

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    account_id INTEGER NOT NULL,
    card_id INTEGER,
    transaction_type_id INTEGER NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    transaction_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'Completed',
    description VARCHAR(255),

    CONSTRAINT fk_tx_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_tx_card
        FOREIGN KEY (card_id)
        REFERENCES cards(card_id),

    CONSTRAINT fk_tx_type
        FOREIGN KEY (transaction_type_id)
        REFERENCES transaction_types(transaction_type_id)
);

CREATE TABLE transfers (
    transfer_id SERIAL PRIMARY KEY,
    from_account_id INTEGER NOT NULL,
    to_account_id INTEGER NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    transfer_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'Completed',
    comment VARCHAR(255),

    CONSTRAINT fk_transfer_from_account
        FOREIGN KEY (from_account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_transfer_to_account
        FOREIGN KEY (to_account_id)
        REFERENCES accounts(account_id)
);

CREATE TABLE loans (
    loan_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    account_id INTEGER NOT NULL,
    principal_amount NUMERIC(14,2) NOT NULL,
    interest_rate NUMERIC(5,2) NOT NULL,
    term_months INTEGER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Active',

    CONSTRAINT fk_loan_client
        FOREIGN KEY (client_id)
        REFERENCES clients(client_id),

    CONSTRAINT fk_loan_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);

CREATE TABLE loan_payments (
    loan_payment_id SERIAL PRIMARY KEY,
    loan_id INTEGER NOT NULL,
    payment_date DATE NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Paid',

    CONSTRAINT fk_loan_payment_loan
        FOREIGN KEY (loan_id)
        REFERENCES loans(loan_id)
);

CREATE TABLE deposit_types (
    deposit_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL,
    interest_rate NUMERIC(5,2) NOT NULL,
    term_months INTEGER NOT NULL
);

CREATE TABLE deposits (
    deposit_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    account_id INTEGER NOT NULL,
    deposit_type_id INTEGER NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Active',

    CONSTRAINT fk_deposit_client
        FOREIGN KEY (client_id)
        REFERENCES clients(client_id),

    CONSTRAINT fk_deposit_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_deposit_type
        FOREIGN KEY (deposit_type_id)
        REFERENCES deposit_types(deposit_type_id)
);

CREATE TABLE fees (
    fee_id SERIAL PRIMARY KEY,
    fee_name VARCHAR(120) NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    fee_type VARCHAR(50) NOT NULL
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    account_id INTEGER NOT NULL,
    fee_id INTEGER,
    service_provider VARCHAR(120) NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    payment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'Completed',

    CONSTRAINT fk_payment_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_payment_fee
        FOREIGN KEY (fee_id)
        REFERENCES fees(fee_id)
);
