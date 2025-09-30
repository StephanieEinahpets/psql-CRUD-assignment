CREATE TABLE IF NOT EXISTS companies (
  company_id SERIAL PRIMARY KEY,
  company_name VARCHAR UNIQUE NOT NULL,
  active BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR UNIQUE NOT NULL,
  company_id INT REFERENCES companies(company_id) ON DELETE CASCADE,
  description VARCHAR,
  price FLOAT,
  active BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS warranties (
  warranty_id SERIAL PRIMARY KEY,
  warranty_months INT NOT NULL,
  product_id INT REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS productscategoriesxref (
  product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
  category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
  PRIMARY KEY(product_id, category_id)
);


INSERT INTO companies (company_name, active)
VALUES ('Some Corporation', TRUE);

INSERT INTO categories (category_name)
VALUES ('Electronics');

INSERT INTO products (product_name, company_id, description, price, active)
VALUES ('Smartphone', 1, 'Latest 5G smartphone', 699.99, TRUE);

INSERT INTO warranties (warranty_months, product_id)
VALUES (24, 1);

INSERT INTO productscategoriesxref (product_id, category_id)
VALUES (1, 1);

SELECT * FROM companies;
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM warranties;

SELECT * FROM products WHERE active = TRUE;

SELECT * FROM products WHERE company_id = 1;

SELECT * FROM companies WHERE company_id = 1;

SELECT c.category_id, c.category_name, p.*
FROM categories c
JOIN productscategoriesxref pcx ON c.category_id = pcx.category_id
JOIN products p ON pcx.product_id = p.product_id
WHERE c.category_id = 1;

SELECT p.product_id, p.product_name, p.description, p.price, p.active,
       w.warranty_months,
       c.category_name
FROM products p
LEFT JOIN warranties w ON p.product_id = w.product_id
LEFT JOIN productscategoriesxref pcx ON p.product_id = pcx.product_id
LEFT JOIN categories c ON pcx.category_id = c.category_id
WHERE p.product_id = 1;

SELECT * FROM warranties WHERE warranty_id = 1;

UPDATE companies
SET company_name = 'Some Corporation', active = FALSE
WHERE company_id = 1;

UPDATE categories
SET category_name = 'Mobile Devices'
WHERE category_id = 1;

UPDATE products
SET description = 'Latest 5G smartphone',
    price = 649.99,
    active = TRUE
WHERE product_id = 1;

UPDATE warranties
SET warranty_months = 36
WHERE warranty_id = 1;

UPDATE productscategoriesxref
SET category_id = 2
WHERE product_id = 1 AND category_id = 1;

DELETE FROM warranties WHERE product_id = 1;
DELETE FROM productscategoriesxref WHERE product_id = 1;
DELETE FROM products WHERE product_id = 1;

DELETE FROM productscategoriesxref WHERE category_id = 1;
DELETE FROM categories WHERE category_id = 1;

DELETE FROM warranties WHERE product_id IN (SELECT product_id FROM products WHERE company_id = 1);
DELETE FROM productscategoriesxref WHERE product_id IN (SELECT product_id FROM products WHERE company_id = 1);
DELETE FROM products WHERE company_id = 1;
DELETE FROM companies WHERE company_id = 1;

DELETE FROM warranties WHERE warranty_id = 1;
