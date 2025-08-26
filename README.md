# PostgreSQL Logical Replication with Docker Compose

This project demonstrates how to set up two PostgreSQL instances (`pg_master` and `pg_replica`) using Docker Compose and configure logical replication between them.

It includes:

- Docker Compose setup for two PostgreSQL containers
- Initialization scripts to create a test database and table
- Sample data insertion into the `pg_master`
- Configuration of logical replication from `pg_master` to `pg_replica`
- Validation steps to ensure replication is working

---

## Project Structure

pg_replication_test/

├── docker-compose.yml

├── init_master/

│ └── init.sql

├── insert_data.sql



---

## How to Run

### 1. Clone the Repository

git clone https://github.com/lillianteixeira/pg-replication-test.git

cd pg-replication-test

### 2. Start the Containers

docker-compose up -d

### 3. Database Initialization

The pg_master container will:

Create a database called testdb

Configure PostgreSQL for logical replication

You can manually create the orders table and insert sample data after the container is running.

### 4. Sample Table and Data

Inside pg_master, connect and run:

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
  ('Keyboard', 1, '2025-08-23');


### 5. Replication Setup

On pg_master:

CREATE PUBLICATION mypub FOR TABLE orders;

On pg_replica:

First, create the same database and table structure:

CREATE DATABASE testDB;
\c testdb

CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  product_name TEXT,
  quantity INTEGER,
  order_date DATE
);


Then, create the subscription:

CREATE SUBSCRIPTION mysub
CONNECTION 'host=pg_master port=5432 user=postgres password=postgres dbname=testdb'
PUBLICATION mypub;

INSERT INTO orders (product_name, quantity, order_date)
VALUES 
  ('Notebook', 1, '2025-08-25'),
  ('Mouse', 2, '2025-08-24'),
  ('Keyboard', 1, '2025-08-23');


## Validation

On pg_replica, query the table to verify that data was replicated:

SELECT * FROM orders;

You should see the same rows inserted on pg_master.
You can insert others rows, if you want to see your replication in action.


## Clean Up

To stop and remove the containers and volumes:

docker-compose down -v


📌 Notes

The replication uses PostgreSQL’s logical replication, not streaming.

This setup is for learning/testing purposes only and not production-ready.

PostgreSQL image: postgres:16


📧 Contact

Feel free to reach out if you have any questions or feedback.
Email: lillianteixeira@gmail.com
