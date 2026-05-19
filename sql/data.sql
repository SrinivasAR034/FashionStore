USE fashion_store;

INSERT INTO categories (category_name) VALUES 
('Men'), ('Women'), ('Kids'), ('Accessories');

INSERT INTO products (category_id, product_name, brand, description, price, stock, sizes, image_url) VALUES 
(1, 'Classic White T-Shirt', 'Nike', 'Premium cotton classic white t-shirt for daily wear.', 25.00, 100, 'S,M,L,XL', 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=500&q=80'),
(1, 'Slim Fit Denim Jeans', 'Levi''s', 'Comfortable stretch denim jeans with slim fit.', 45.00, 50, '30,32,34,36', 'https://images.unsplash.com/photo-1542272604-780c8dc3ea65?auto=format&fit=crop&w=500&q=80'),
(2, 'Floral Summer Dress', 'Zara', 'Lightweight floral print summer dress perfect for casual outings.', 35.00, 30, 'XS,S,M,L', 'https://images.unsplash.com/photo-1572804013309-82a89b4baf8e?auto=format&fit=crop&w=500&q=80'),
(2, 'Leather Jacket', 'H&M', 'Classic black leather biker jacket.', 120.00, 15, 'S,M,L', 'https://images.unsplash.com/photo-1551028719-00167b16eac5?auto=format&fit=crop&w=500&q=80'),
(3, 'Kids Graphic T-Shirt', 'Puma', 'Colorful graphic t-shirt for kids.', 15.00, 200, '4Y,6Y,8Y', 'https://images.unsplash.com/photo-1519241047957-be31d7379a5d?auto=format&fit=crop&w=500&q=80'),
(4, 'Aviator Sunglasses', 'Ray-Ban', 'Classic aviator sunglasses with UV protection.', 85.00, 40, 'Free Size', 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=500&q=80');

INSERT INTO users (full_name, email, phone, password, address, city, state, pincode) VALUES
('John Doe', 'john@example.com', '1234567890', 'password', '123 Main St', 'New York', 'NY', '10001');
