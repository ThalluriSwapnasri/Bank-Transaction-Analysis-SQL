CREATE DATABASE bank_db;
USE bank_db;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    balance INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    amount INT,
    transaction_type VARCHAR(10),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);
INSERT INTO customers VALUES
(1, 'Ravi', 'Hyderabad'),
(2, 'Priya', 'Bangalore'),
(3, 'Arjun', 'Chennai');
INSERT INTO accounts VALUES
(101, 1, 50000),
(102, 2, 30000),
(103, 3, 40000);
INSERT INTO transactions VALUES
(1, 101, 10000, 'deposit', '2024-01-10'),
(2, 101, 5000, 'withdraw', '2024-01-12'),
(3, 102, 2000, 'deposit', '2024-01-11'),
(4, 103, 7000, 'withdraw', '2024-01-13'),
(5, 101, 3000, 'deposit', '2024-01-15');
SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM transactions;
SELECT c.name, a.account_id, a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;
SELECT c.name, t.amount, t.transaction_type
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id;
SELECT SUM(balance) FROM accounts;
SELECT c.name, SUM(a.balance)
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
GROUP BY c.name;
SELECT SUM(amount)
FROM transactions
WHERE transaction_type = 'deposit';
SELECT SUM(amount)
FROM transactions
WHERE transaction_type = 'withdraw';
SELECT * FROM transactions
ORDER BY amount DESC
LIMIT 1
select * FROM transactions
WHERE amount > 5000;
SELECT account_id,
SUM(CASE 
    WHEN transaction_type = 'deposit' THEN amount
    ELSE -amount
END) AS net_change
FROM transactions
GROUP BY account_id;