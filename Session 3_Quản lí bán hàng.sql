CREATE SCHEMA sales;

CREATE TABLE sales.Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(50),
    price NUMERIC(12,2),
    stock_quantity INTEGER
);
CREATE TABLE sales.Orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    member_id INTEGER REFERENCES library.Members(member_id)
);
CREATE TABLE sales.OrderDetails (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES sales.Orders(order_id),
    product_id INTEGER REFERENCES sales.Products(product_id),
    quantity INTEGER
);