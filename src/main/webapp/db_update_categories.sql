-- 1. Create categories table
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

-- 2. Add category_id to products table
-- We use ALTER TABLE to add the column and set up the foreign key
ALTER TABLE products 
ADD COLUMN category_id INT,
ADD CONSTRAINT fk_product_category 
FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL;

-- 3. (Optional) Insert some default categories
INSERT IGNORE INTO categories (name) VALUES ('Electronics'), ('Clothing'), ('Home & Kitchen'), ('Books');
