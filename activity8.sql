CREATE TABLE IF NOT EXISTS Salesman(
  Salesman_id TEXT PRIMARY KEY,
  name TEXT,
  city TEXT,
  commision TEXT
);
INSERT INTO Salesman(Salesman_id, name, city, commision) VALUES
  ("5001", "James Vince", "New York", "0.15"),
  ("5002", "David Warner", "Paris", "0.13"),
  ("5005", "Martin Guptill", "California", "0.11"),
  ("5006", "Jason Holder", "Rome", "0.14"),
  ("5007", "David Miller", "San Jose", "0.13"),
  ("5003", "Sikandar Raza", "Berlin", "0.12");
CREATE TABLE IF NOT EXISTS Customer(
  customer_id TEXT,
  cust_name TEXT PRIMARY KEY,
  city TEXT,
  grade TEXT,
  Salesman_id TEXT
);
INSERT INTO Customer(customer_id, cust_name, city, grade, Salesman_id) VALUES
  ("3002", "James Neesham", "Moscow", "100", "5001"),
  ("3007", "Chris Woakes", "New York", "200", "5001"),
  ("3005", "Mitchell Starc", "California", "200", "5002"),
  ("3008", "Reeza Hendricks", "London", "300", "5002"),
  ("3004", "Alzaari Joseph", "San Jose", "300", "5006"),
  ("3009", "Haider Ali", "Moscow", "100", "5003"),
  ("3003", "Taskin Ahmed", "Paris", "200", "5007"),
  ("3001", "Dasun Shanaka", "Berlin", "", "5005");
CREATE TABLE IF NOT EXISTS Orders(
  ord_no TEXT PRIMARY KEY,
  purch_amt TEXT,
  ord_date TEXT,
  customer_id TEXT,
  Salesman_id TEXT
);
INSERT INTO Orders(ord_no, purch_amt, ord_date, customer_id, Salesman_id) VALUES
 ("70001", "150.5", "2012-10-05", "3005", "5002"),
 ("70009", "270.65", "2012-09-10", "3001", "5001"),
 ("70002", "65.5", "2012-10-05", "3002", "5007"),
 ("70004", "110.5", "2012-08-17", "3009", "5007"),
 ("70007", "948.5", "2012-09-10", "3005", "5005"),
 ("70005", "2400.6", "2012-07-27", "3007", "5006");
SELECT customer.cust_name, salesman.name, salesman.city
FROM Customer
JOIN Salesman ON Customer.city = Salesman.city;
SELECT Customer.cust_name, Salesman.name
FROM Customer
JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id;
SELECT Orders.ord_no, Customer.cust_name, Orders.customer_id, Orders.Salesman_id
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
WHERE Customer.city <> Salesman.city;
SELECT Orders.ord_no, Customer.cust_name
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id;
SELECT Customer.cust_name AS "Customer", Customer.grade AS "Grade"
FROM Orders
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE Customer.grade IS NOT NULL;
SELECT Customer.cust_name AS "Customer",
Customer.city AS "City",
Salesman.name AS "Salesman",
Salesman.commission
FROM Customer
JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id
WHERE Salesman.commission BETWEEN 0.12 AND 0.14;
SELECT Orders.ord_no, Customer.cust_name, Salesman.commission AS "Commission%",
Orders.purch_amt * Salesman.commission AS "Commission"
FROM Orders
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE Customer.grade >= 200;
SELECT *
FROM Customer
JOIN Orders ON Customer.customer_id = Orders.customer_id
WHERE Orders.ord_date = '2012-10-05';