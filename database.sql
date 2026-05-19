CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    password VARCHAR(255) NOT NULL,
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    product_name VARCHAR(255) NOT NULL,
    brand VARCHAR(100),
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    discount_price DECIMAL(10,2),
    stock_quantity INT DEFAULT 0,
    image_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    product_id INT,
    quantity INT DEFAULT 1,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total_amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50),
    delivery_address TEXT,
    order_status VARCHAR(50) DEFAULT 'Pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

-- Insert sample categories
MERGE INTO categories (category_id, category_name) VALUES (1, 'Men'), (2, 'Women'), (3, 'Kids');

-- Insert sample products
MERGE INTO products (product_id, category_id, product_name, brand, description, price, discount_price, stock_quantity, image_url) VALUES 
(1, 1, 'Classic White Shirt', 'Polo', 'Premium cotton classic white shirt for men.', 1500.00, 1200.00, 50, 'images/products/men-shirt.jpg'),
(2, 1, 'Denim Jeans', 'Levi''s', 'Comfortable blue denim jeans.', 2500.00, 2000.00, 30, 'images/products/men-jeans.jpg'),
(3, 2, 'Floral Summer Dress', 'Zara', 'Beautiful floral dress for summer.', 3000.00, 2500.00, 20, 'images/products/women-dress.jpg'),
(4, 2, 'Silk Saree', 'FabIndia', 'Traditional silk saree for occasions.', 5000.00, 4500.00, 10, 'images/products/women-saree.jpg'),
(5, 3, 'Kids Graphic T-Shirt', 'H&M', 'Cool graphic tee for kids.', 800.00, 600.00, 40, 'images/products/kids-tshirt.jpg'),
(6, 1, 'Leather Moto Jacket', 'AllSaints', 'Premium black leather jacket.', 8500.00, 7000.00, 15, 'https://picsum.photos/seed/jacket6/300/400'),
(7, 1, 'Formal Suit Navy', 'Hugo Boss', 'Elegant navy blue formal suit for men.', 12000.00, 10000.00, 10, 'https://picsum.photos/seed/suit7/300/400'),
(8, 2, 'Evening Gown', 'Vera Wang', 'Stunning red evening gown.', 15000.00, 13500.00, 5, 'https://picsum.photos/seed/gown8/300/400'),
(9, 2, 'Designer Handbag', 'Gucci', 'Luxury leather handbag.', 25000.00, 24000.00, 8, 'https://picsum.photos/seed/bag9/300/400'),
(10, 3, 'Denim Overalls', 'OshKosh', 'Cute denim overalls for kids.', 1200.00, 900.00, 25, 'https://picsum.photos/seed/overall10/300/400'),
(11, 3, 'Party Dress Pink', 'Gymboree', 'Sparkly pink party dress for girls.', 1500.00, 1200.00, 20, 'https://picsum.photos/seed/dress11/300/400'),
(12, 1, 'Casual Chinos', 'Dockers', 'Comfortable stretch cotton chinos for everyday wear.', 2000.00, 1800.00, 45, 'https://picsum.photos/seed/pants12/300/400'),
(13, 1, 'Classic Oxford Shoes', 'Clarks', 'Premium leather oxford shoes for formal occasions.', 6500.00, 5800.00, 20, 'https://picsum.photos/seed/shoes13/300/400'),
(14, 1, 'Winter Wool Coat', 'Tommy Hilfiger', 'Warm and stylish winter coat for men.', 9500.00, 8000.00, 12, 'https://picsum.photos/seed/coat14/300/400'),
(15, 1, 'Polo T-Shirt Blue', 'Lacoste', 'Classic fit blue polo t-shirt.', 3000.00, 2500.00, 60, 'https://picsum.photos/seed/polo15/300/400'),
(16, 1, 'Sport Sunglasses', 'Ray-Ban', 'Polarized sports sunglasses for outdoor activities.', 4500.00, 4000.00, 35, 'https://picsum.photos/seed/glass16/300/400'),
(17, 2, 'Stiletto High Heels', 'Steve Madden', 'Elegant black high heels for parties.', 4000.00, 3500.00, 18, 'https://picsum.photos/seed/heels17/300/400'),
(18, 2, 'Winter Trench Coat', 'Burberry', 'Classic beige trench coat for women.', 18000.00, 16000.00, 8, 'https://picsum.photos/seed/trench18/300/400'),
(19, 2, 'Floral Blouse', 'Mango', 'Light and breezy floral print blouse.', 2200.00, 1800.00, 40, 'https://picsum.photos/seed/blouse19/300/400'),
(20, 2, 'Yoga Activewear Set', 'Lululemon', 'Seamless activewear set for workouts.', 5500.00, 5000.00, 25, 'https://picsum.photos/seed/yoga20/300/400'),
(21, 2, 'Pearl Necklace', 'Tiffany', 'Elegant freshwater pearl necklace.', 12000.00, 11000.00, 10, 'https://picsum.photos/seed/pearl21/300/400'),
(22, 3, 'Colorful Kids Sweater', 'Gap', 'Warm knitted sweater with colorful patterns.', 1800.00, 1500.00, 30, 'https://picsum.photos/seed/sweater22/300/400'),
(23, 3, 'School Backpack', 'Nike', 'Durable school backpack with multiple compartments.', 2500.00, 2000.00, 50, 'https://picsum.photos/seed/pack23/300/400'),
(24, 3, 'Kids Running Shoes', 'Adidas', 'Comfortable running shoes for active kids.', 3000.00, 2500.00, 40, 'https://picsum.photos/seed/shoe24/300/400'),
(25, 3, 'Summer Straw Hat', 'Carter''s', 'Cute summer hat to protect from the sun.', 600.00, 450.00, 60, 'https://picsum.photos/seed/hat25/300/400'),
(26, 3, 'Cotton Pajama Set', 'Mothercare', 'Soft 100% cotton pajama set for comfortable sleep.', 1000.00, 850.00, 35, 'https://picsum.photos/seed/pj26/300/400');
