-- ============================================
-- Fashion Store - MySQL Database Setup
-- Run this script in MySQL Workbench or CLI
-- ============================================

CREATE DATABASE IF NOT EXISTS fashion_store;
USE fashion_store;

-- Drop tables in reverse dependency order (if re-running)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS cart;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

-- Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    password VARCHAR(255) NOT NULL,
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Categories Table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Products Table
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    product_name VARCHAR(255) NOT NULL,
    brand VARCHAR(100),
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    discount_price DECIMAL(10,2) DEFAULT 0,
    stock_quantity INT DEFAULT 0,
    image_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Cart Table
CREATE TABLE cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 1,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Orders Table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50),
    delivery_address TEXT,
    order_status VARCHAR(50) DEFAULT 'Pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Order Items Table
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================
-- Seed Data
-- ============================================

-- Categories
INSERT INTO categories (category_name) VALUES ('Men'), ('Women'), ('Kids');

-- Products: Men's Collection (category_id = 1)
INSERT INTO products (category_id, product_name, brand, description, price, discount_price, stock_quantity, image_url) VALUES
(1, 'Classic White Shirt', 'Polo Ralph Lauren', 'Premium cotton classic white shirt, perfect for formal and casual occasions. Features a tailored fit with button-down collar.', 1999.00, 1499.00, 50, 'https://images.unsplash.com/photo-1603252109303-2751441dd157?w=500&fit=crop'),
(1, 'Blue Denim Jeans', 'Levi''s', 'Iconic 501 original fit jeans in classic blue denim. Comfortable stretch cotton blend for all-day wear.', 2999.00, 2499.00, 35, 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=500&fit=crop'),
(1, 'Leather Moto Jacket', 'AllSaints', 'Premium black leather biker jacket with asymmetric zip closure. A timeless wardrobe essential.', 8999.00, 7499.00, 15, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=500&fit=crop'),
(1, 'Navy Formal Suit', 'Hugo Boss', 'Elegant navy blue two-piece formal suit. Slim fit design with premium wool blend fabric.', 12999.00, 10999.00, 10, 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=500&fit=crop'),
(1, 'Casual Chinos', 'Dockers', 'Comfortable stretch cotton chinos in khaki. Perfect for smart-casual everyday wear.', 1999.00, 1599.00, 45, 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=500&fit=crop'),
(1, 'Classic Oxford Shoes', 'Clarks', 'Premium tan leather oxford shoes for formal occasions. Cushioned insole for comfort.', 6999.00, 5999.00, 20, 'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=500&fit=crop'),
(1, 'Winter Wool Coat', 'Tommy Hilfiger', 'Warm and stylish charcoal wool overcoat. Double-breasted design with peak lapels.', 9999.00, 8499.00, 12, 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=500&fit=crop'),
(1, 'Polo T-Shirt', 'Lacoste', 'Classic fit polo t-shirt in royal blue. Signature crocodile logo embroidered on chest.', 2999.00, 2499.00, 60, 'https://images.unsplash.com/photo-1586790170083-2f9ceadc732d?w=500&fit=crop'),
(1, 'Aviator Sunglasses', 'Ray-Ban', 'Iconic aviator sunglasses with gold frame and green polarized lenses. UV400 protection.', 4999.00, 4499.00, 30, 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500&fit=crop');

-- Products: Women's Collection (category_id = 2)
INSERT INTO products (category_id, product_name, brand, description, price, discount_price, stock_quantity, image_url) VALUES
(2, 'Floral Summer Dress', 'Zara', 'Beautiful floral print midi dress perfect for summer outings. Lightweight and breathable fabric.', 2999.00, 2499.00, 25, 'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=500&fit=crop'),
(2, 'Silk Saree', 'FabIndia', 'Traditional Banarasi silk saree in deep maroon with golden zari work. Perfect for festive occasions.', 5999.00, 4999.00, 10, 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=500&fit=crop'),
(2, 'Red Evening Gown', 'Vera Wang', 'Stunning floor-length red evening gown with off-shoulder design. Make a statement at any event.', 15999.00, 13999.00, 5, 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=500&fit=crop'),
(2, 'Designer Handbag', 'Gucci', 'Luxury leather crossbody handbag in classic black. Gold-tone hardware with adjustable strap.', 24999.00, 22999.00, 8, 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=500&fit=crop'),
(2, 'Stiletto High Heels', 'Steve Madden', 'Elegant black patent stiletto heels. 4-inch heel height, perfect for parties and events.', 3999.00, 3499.00, 18, 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=500&fit=crop'),
(2, 'Trench Coat', 'Burberry', 'Classic beige trench coat with iconic check lining. Water-resistant gabardine fabric.', 18999.00, 16999.00, 8, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=500&fit=crop'),
(2, 'Floral Blouse', 'Mango', 'Light and breezy floral print blouse with ruffled sleeves. Perfect for office and casual wear.', 1999.00, 1599.00, 40, 'https://images.unsplash.com/photo-1609357605129-26f69add5d6e?w=500&fit=crop'),
(2, 'Pearl Necklace', 'Tiffany & Co', 'Elegant freshwater pearl strand necklace with sterling silver clasp. Timeless elegance.', 12999.00, 11499.00, 10, 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=500&fit=crop');

-- Products: Kids' Collection (category_id = 3)
INSERT INTO products (category_id, product_name, brand, description, price, discount_price, stock_quantity, image_url) VALUES
(3, 'Graphic T-Shirt', 'H&M Kids', 'Cool superhero graphic tee for kids. 100% organic cotton, soft and comfortable.', 799.00, 599.00, 40, 'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=500&fit=crop'),
(3, 'Denim Overalls', 'OshKosh', 'Adorable denim overalls for toddlers. Adjustable straps with snap closures.', 1299.00, 999.00, 25, 'https://images.unsplash.com/photo-1522771930-78848d9293e8?w=500&fit=crop'),
(3, 'Pink Party Dress', 'Gymboree', 'Sparkly pink tulle party dress for girls. Perfect for birthdays and celebrations.', 1599.00, 1299.00, 20, 'https://images.unsplash.com/photo-1518831959646-742c3a14ebf7?w=500&fit=crop'),
(3, 'Colorful Sweater', 'Gap Kids', 'Warm knitted sweater with rainbow stripe pattern. Soft acrylic-cotton blend.', 1799.00, 1499.00, 30, 'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=500&fit=crop'),
(3, 'School Backpack', 'Nike Kids', 'Durable school backpack with multiple compartments. Padded straps and laptop sleeve.', 2499.00, 1999.00, 50, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&fit=crop'),
(3, 'Kids Running Shoes', 'Adidas', 'Lightweight running shoes with Velcro straps. Cushioned sole for active kids.', 2999.00, 2499.00, 40, 'https://images.unsplash.com/photo-1560769629-975ec94e6a86?w=500&fit=crop'),
(3, 'Summer Straw Hat', 'Carter''s', 'Cute summer straw hat with ribbon detail. Protect your little one from the sun.', 599.00, 449.00, 60, 'https://images.unsplash.com/photo-1521369909029-2afed882baee?w=500&fit=crop'),
(3, 'Cotton Pajama Set', 'Mothercare', 'Soft 100% cotton pajama set with cute animal prints. For comfortable sleep.', 999.00, 849.00, 35, 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=500&fit=crop');
