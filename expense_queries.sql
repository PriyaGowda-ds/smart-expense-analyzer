CREATE DATABASE expense_db;
USE expense_db;

CREATE TABLE expenses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    expense_date DATE,
    category VARCHAR(30),
    description VARCHAR(100),
    amount DECIMAL(10,2),
    payment_mode VARCHAR(20)
);
Describe expenses;
USE expense_db;

INSERT INTO expenses (expense_date, category, description, amount, payment_mode) VALUES
('2026-09-02','Food','Lunch at canteen',120.00,'UPI'),
('2026-09-04','Travel','Bus pass',600.00,'UPI'),
('2026-09-07','Food','Groceries',850.00,'Card'),
('2026-09-10','Bills','Mobile recharge',299.00,'UPI'),
('2026-09-12','Entertainment','Movie tickets',400.00,'UPI'),
('2026-09-15','Shopping','Kurta',1500.00,'Card'),
('2026-09-18','Food','Dinner with friends',650.00,'UPI'),
('2026-09-20','Education','Course material',900.00,'UPI'),
('2026-09-22','Travel','Auto fare',180.00,'Cash'),
('2026-09-25','Food','Snacks',150.00,'Cash'),
('2026-09-27','Bills','Electricity bill',780.00,'UPI'),
('2026-09-29','Shopping','Stationery',320.00,'Cash'),
('2026-10-01','Travel','Bus pass',600.00,'UPI'),
('2026-10-03','Food','Groceries',920.00,'Card'),
('2026-10-05','Food','Lunch',130.00,'UPI'),
('2026-10-08','Bills','Mobile recharge',299.00,'UPI'),
('2026-10-11','Entertainment','OTT subscription',199.00,'Card'),
('2026-10-14','Shopping','Festival shopping',4800.00,'Card'),
('2026-10-16','Food','Sweets',450.00,'Cash'),
('2026-10-19','Education','Online course fee',1200.00,'UPI'),
('2026-10-21','Travel','Train ticket home',350.00,'UPI'),
('2026-10-24','Food','Dinner out',700.00,'UPI'),
('2026-10-27','Bills','Electricity bill',820.00,'UPI'),
('2026-10-30','Entertainment','Movie',420.00,'UPI'),
('2026-11-01','Travel','Bus pass',600.00,'UPI'),
('2026-11-03','Food','Groceries',1050.00,'Card'),
('2026-11-06','Food','Lunch',140.00,'UPI'),
('2026-11-08','Bills','Mobile recharge',299.00,'UPI'),
('2026-11-10','Shopping','Headphones',1800.00,'Card'),
('2026-11-12','Food','Dinner with friends',800.00,'UPI'),
('2026-11-15','Education','Printouts and notes',250.00,'Cash'),
('2026-11-17','Entertainment','Game subscription',350.00,'Card'),
('2026-11-19','Travel','Auto fare',200.00,'Cash'),
('2026-11-21','Food','Snacks',180.00,'Cash'),
('2026-11-23','Bills','Electricity bill',850.00,'UPI'),
('2026-11-25','Food','Cafe',380.00,'UPI');

select count(*) from expenses;
select *from expenses limit 5;

/*Query 1: How much was spent in each category?*/
SELECT category, SUM(amount) AS total_spent
FROM expenses
GROUP BY category
ORDER BY total_spent DESC;

/*How much was spent in each month?*/
SELECT DATE_FORMAT(expense_date, '%Y-%m') AS month,
       SUM(amount) AS monthly_total
FROM expenses
GROUP BY month
ORDER BY month;

/*Which payment mode is used most?*/
SELECT payment_mode, COUNT(*) AS transactions, SUM(amount) AS total
FROM expenses
GROUP BY payment_mode;

SELECT * FROM expenses;