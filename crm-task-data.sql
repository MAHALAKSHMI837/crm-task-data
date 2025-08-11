
-- CRM Sales & Support Management Database

-- 1. Customers Table
CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    city VARCHAR(50),
    country VARCHAR(50)
);

-- 2. Products Table
CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

-- 3. Orders Table
CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES Customers(customer_id),
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL
);

-- 4. Order_Items Table
CREATE TABLE Order_Items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES Orders(order_id),
    product_id INT REFERENCES Products(product_id),
    quantity INT NOT NULL
);

-- 5. Payments Table
CREATE TABLE Payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES Orders(order_id),
    payment_date DATE,
    amount DECIMAL(10,2),
    method VARCHAR(20)
);

-- 6. Support_Tickets Table
CREATE TABLE Support_Tickets (
    ticket_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES Customers(customer_id),
    issue TEXT,
    status VARCHAR(20),
    created_at DATE
);

-- Sample Data
INSERT INTO Customers (name, email, phone, city, country) VALUES
('Alice Johnson', 'alice@example.com', '9876543210', 'Bangalore', 'India'),
('Bob Smith', 'bob@example.com', '9123456780', 'Hyderabad', 'India');

INSERT INTO Products (name, category, price, stock) VALUES
('CRM Pro', 'Software', 199.99, 50),
('Analytics Suite', 'Software', 299.99, 30);

INSERT INTO Orders (customer_id, order_date, status) VALUES
(1, '2025-07-01', 'Shipped'),
(2, '2025-07-05', 'Pending');

INSERT INTO Order_Items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 2, 1),
(2, 1, 1);

INSERT INTO Payments (order_id, payment_date, amount, method) VALUES
(1, '2025-07-02', 699.97, 'Credit Card');

INSERT INTO Support_Tickets (customer_id, issue, status, created_at) VALUES
(1, 'Login issue', 'Open', '2025-07-10');

-- Example Queries
-- 1. Monthly Revenue
SELECT DATE_TRUNC('month', payment_date) AS month, SUM(amount) AS revenue
FROM Payments
GROUP BY month;

-- 2. Top Customers
SELECT c.name, SUM(p.amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Payments p ON o.order_id = p.order_id
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 5;

-- 3. Unresolved Tickets > 7 days
SELECT * FROM Support_Tickets
WHERE status != 'Closed' AND created_at < CURRENT_DATE - INTERVAL '7 days';
