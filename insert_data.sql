\c testDB

CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  product_name TEXT,
  quantity INTEGER,
  order_date DATE
);

INSERT INTO orders (product_name, quantity, order_date)
VALUES 
  ('Notebook', 1, '2025-08-25'),
  ('Mouse', 2, '2025-08-24'),
  ('Teclado', 1, '2025-08-23');
