-- USERS TABLE
CREATE TABLE users (
    userId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    userName VARCHAR(12) UNIQUE NOT NULL,
    userDesc VARCHAR(50),
    email VARCHAR(100) UNIQUE NOT NULL
);


--CATEGORIES TABLE
CREATE TABLE categories (
    categoryId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    categoryName VARCHAR(50) NOT NULL,
    categoryDesc VARCHAR(255),
    isMain BOOLEAN DEFAULT FALSE,
    mainCategoryId UUID,
    FOREIGN KEY (mainCategoryId) REFERENCES categories(categoryId)
);


--PRODUCTS TABLE
CREATE TABLE products (
    productId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    productName VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    productDesc TEXT,
    stock INT DEFAULT 0,
    categoryId UUID,
    userid UUID,
    FOREIGN KEY (categoryId) REFERENCES categories(categoryId),
    FOREIGN KEY (userId) REFERENCES users(userId)
);


--ORDERS TABLE
CREATE TABLE orders (
    orderId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    userId UUID NOT NULL,
    totalAmount NUMERIC(10, 2) NOT NULL,
    status VARCHAR(30) DEFAULT 'pending',
    orderDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES users(userId)
);


--ORDER ITEMS TABLE
CREATE TABLE order_items (
    orderItemId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    orderId UUID NOT NULL,
    productId UUID NOT NULL,
    quantity INT NOT NULL,
    priceAtPurchase NUMERIC(10, 2) NOT NULL,
    FOREIGN KEY (orderId) REFERENCES orders(orderId) ON DELETE CASCADE,
    FOREIGN KEY (productId) REFERENCES products(productId)
);


--PAYMENTS TABLE
CREATE TABLE payments (
    paymentId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    orderId UUID NOT NULL,
    userId UUID NOT NULL,
    amount NUMERIC(10, 2) NOT NULL,
    paymentMethod VARCHAR(50),
    paymentStatus VARCHAR(30) DEFAULT 'pending',
    paidAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (orderId) REFERENCES orders(orderId),
    FOREIGN KEY (userId) REFERENCES users(userId)
);


--REVIEWS TABLE
CREATE TABLE reviews (
    reviewId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    productId UUID NOT NULL,
    userId UUID NOT NULL,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (productId) REFERENCES products(productId) ON DELETE CASCADE,
    FOREIGN KEY (userId) REFERENCES users(userId)
);

--CART TABLE
CREATE TABLE cart (
    cartId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    userId UUID UNIQUE NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES users(userId) ON DELETE CASCADE
);
--CART_ITEMS TABLE
CREATE TABLE cart_items (
    cartItemId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    cartId UUID NOT NULL,
    productId UUID NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    addedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cartId) REFERENCES cart(cartId) ON DELETE CASCADE,
    FOREIGN KEY (productId) REFERENCES products(productId) ON DELETE CASCADE,
    UNIQUE (cartId, productId)
);
--USERS DATA
SELECT * FROM users;
SELECT username, password FROM users;
SELECT username, password, password LIKE '$2b$%' AS is_hashed FROM users;
SELECT username, password, password LIKE '$2b$%' AS is_hashed FROM users ORDER BY username;
ALTER TABLE users
ADD COLUMN fullName VARCHAR(20),
ADD COLUMN role VARCHAR(20);
ALTER TABLE users
DROP COLUMN userDesc;
INSERT INTO users(userName,email,fullName,role)VALUES
('Ann','ann@gmail.com','Ann Nyawira','admin'),
('Grace','grace@gmail.com','Grace Wambui','seller'),
('Stacy','stacy@gmail.com','Stacy Wanjiru','buyer'),
('Mary','mary@gmail.com','Mary Celes','buyer'),
('Amie','amie@gmail.com','Amie Mwende','buyer');
ALTER TABLE users 
ADD COLUMN password VARCHAR (255);
INSER
--CATEGORIES
--main category
SELECT * FROM categories;
INSERT INTO categories(categoryName,categoryDesc,isMain)VALUES
('Clothes','Apparel and garments for men, women, and kids',TRUE),
('Accessories','Bags, watches, belts, jewelry, and headwear',TRUE),
('Shoes','Footwear for casual, formal, and sports wear',  TRUE);

-- Subcategories under Clothes
INSERT INTO categories (categoryName, categoryDesc, isMain, mainCategoryId) VALUES
('Tops & T-Shirts', 'Casual tees, polo shirts, and blouses', FALSE, '3550264c-912f-4ad7-8edb-98b373dd0c50'),
('Bottoms & Jeans', 'Denim jeans, chinos, skirts, and shorts', FALSE, '3550264c-912f-4ad7-8edb-98b373dd0c50'),
('Jackets & Hoodies', 'Outerwear, sweatshirts, and blazers', FALSE, '3550264c-912f-4ad7-8edb-98b373dd0c50');

-- Subcategories under Accessories
INSERT INTO categories (categoryName, categoryDesc, isMain, mainCategoryId) VALUES
('Watches & Jewelry','Wristwatches, bracelets, and necklaces', FALSE, '84e83157-31e7-4bd8-b731-a9d03dc49c52'),
('Bags & Backpacks','Laptop backpacks, handbags, and wallets', FALSE, '84e83157-31e7-4bd8-b731-a9d03dc49c52');

-- Subcategories under Shoes
INSERT INTO categories (categoryName, categoryDesc, isMain, mainCategoryId) VALUES
('Sneakers','Everyday casual and athletic sneakers', FALSE,'82011cd2-d744-4621-980a-3ba48023eb81'),
('Formal Shoes','Leather dress shoes, loafers, and heels',FALSE,'82011cd2-d744-4621-980a-3ba48023eb81');

--PRODUCTS DATA
SELECT * FROM products;
INSERT INTO products (productName, price, productDesc, categoryId, userId, stock) VALUES
-- Clothes
('Classic T-Shirt', 1200, '100% cotton breathable everyday tee in black and white',
'fb087de8-701a-422b-a422-3b45db6af2a4','d299a8e1-beb5-480f-8e10-e271942676e3', 50),

('Slim Fit  Trousers', 2800, 'Stretch-cotton khaki chinos suitable for casual and office wear',
 'a64727d8-1001-4c4e-b9e3-fcc9b9c7fa0b','d299a8e1-beb5-480f-8e10-e271942676e3', 35),

('Fleece Hoodie', 3500, 'Heavyweight cotton-blend hoodie with front pockets',
'ac45d8f7-d7be-4356-96df-031b9c94228f','d299a8e1-beb5-480f-8e10-e271942676e3', 25),

-- Accessories
('Minimalist Leather Watch', 4500, 'Water-resistant analog wristwatch with genuine brown leather strap',
'2d5d612b-ac90-43de-bcab-5db7e334fc5e','d299a8e1-beb5-480f-8e10-e271942676e3', 15),

('Laptop Backpack', 3800, 'Water-repellent 15.6-inch laptop bag with USB charging port',
 'b7227b05-8cbd-4942-8fa3-13fceceeaa39','d299a8e1-beb5-480f-8e10-e271942676e3', 30),

-- Shoes
('Canvas Low-Top Sneakers', 3200, 'Lightweight vulcanized rubber sole sneakers for daily wear',
 '41803e13-d6d4-4cd7-90e4-3863ec772b0a','d299a8e1-beb5-480f-8e10-e271942676e3', 40),

('Leather Loafers', 5500, 'Handcrafted slip-on formal dress shoes in dark tan',
'ff79a247-208b-4c58-9435-1fc8ce1c1d42','d299a8e1-beb5-480f-8e10-e271942676e3', 12);
UPDATE products
SET productName='Slim Fit Trousers'
WHERE productName='Slim Fit  Trousers';

--ORDERS DATA
SELECT * FROM orders;
INSERT INTO orders(userId,status,totalAmount) VALUES
--Mary: Cotton Polo Shirt (1500) + Slim Fit Denim Jeans (3000) = 4500
('8a1075d0-15e3-43a4-b16a-0fbe91a99513','delivered',4500), --mary
('47277ca8-cebf-47f9-90b5-c6defec75968','pending',6000), --amie
('704dce5b-e1e6-4372-8bf1-8c165780ac48','paid',3000), --stacy
('704dce5b-e1e6-4372-8bf1-8c165780ac48','paid',2000),--stacy
('4429bbad-d794-4839-9f65-61ba7590bd15','cancelled',5000); --Ann

DELETE FROM orders WHERE orderId='c031e55c-c1f1-44d3-a918-5ca0ceffaf3c';
--ORDER ITEMS DATA--undone--
SELECT * FROM order_items;
SELECT * FROM users;
SELECT * FROM products;
SELECT * FROM products WHERE price>=4000;
SELECT * FROM users WHERE role='buyer';
SELECT * FROM orders WHERE status='pending';

INSERT INTO order_items(orderId,productId,quantity,priceAtPurchase)VALUES
-- Order 1 (Mary, delivered, 4500): 4500
((SELECT orderId FROM orders WHERE totalAmount = 4500 AND status = 'delivered' LIMIT 1),
(SELECT productId FROM products WHERE productName = 'Minimalist Leather Watch' LIMIT 1),
1, 4500),
 ------

INSERT INTO order_items (orderId, productId, quantity, priceAtPurchase)
SELECT o.orderId, p.productId, v.qty, p.price
FROM (VALUES
    ('Mary',  4500, 'Minimalist Leather Watch', 1),
    ('Amie',  6000, 'Slim Fit Trousers',        1),
    ('Amie',  6000, 'Canvas Low-Top Sneakers',  1),
    ('Stacy', 3500, 'Fleece Hoodie',            1),
    ('Stacy', 2400, 'Classic T-Shirt',          2),
    ('Ann',   5000, 'Classic T-Shirt',          1),
    ('Ann',   5000, 'Laptop Backpack',          1)
) AS v(userName, orderTotal, productName, qty)
JOIN users    u ON u.userName    = v.userName
JOIN orders   o ON o.userId      = u.userId AND o.totalAmount = v.orderTotal
JOIN products p ON p.productName = v.productName;



--inner join 2 tables--
SELECT p.productId,p.productName,p.productDesc,c.categoryName AS category 
FROM products AS p --1table
JOIN categories AS c ON c.categoryName=p.productName;

--PAYMENTS DATA
INSERT INTO payments (orderId, userId, amount, paymentMethod, paymentStatus, paidAt)
SELECT
    o.orderId,
    o.userId,
    o.totalAmount,
    CASE u.userName
        WHEN 'Mary'  THEN 'M-Pesa'
        WHEN 'Amie'  THEN 'Credit Card'
        WHEN 'Stacy' THEN 'M-Pesa'
        ELSE 'Credit Card'
    END,
    CASE o.status
        WHEN 'delivered' THEN 'completed'
        WHEN 'paid'      THEN 'completed'
        WHEN 'pending'   THEN 'pending'
        WHEN 'cancelled' THEN 'refunded'
        ELSE 'pending'
    END,
    CASE WHEN o.status = 'pending' THEN NULL
         ELSE o.orderDate + INTERVAL '10 minutes'
    END
FROM orders o
JOIN users u ON u.userId = o.userId;


--REVIEWS DATA 
 INSERT INTO reviews (userId, productId, rating, comment) VALUES
((SELECT userId FROM users WHERE userName = 'Mary'),
 (SELECT productId FROM products WHERE productName = 'Classic T-Shirt'),
 5, 'Very soft cotton and fits true to size even after washing.'),

((SELECT userId FROM users WHERE userName = 'Amie'),
 (SELECT productId FROM products WHERE productName = 'Canvas Low-Top Sneakers'),
 4, 'Comfortable for daily walking, though the white sole needs frequent wiping.'),

((SELECT userId FROM users WHERE userName = 'Mary'),
 (SELECT productId FROM products WHERE productName = 'Minimalist Leather Watch'),
 5, 'Clean minimalist dial and the leather strap feels sturdy and classy.'),

((SELECT userId FROM users WHERE userName = 'Stacy'),
 (SELECT productId FROM products WHERE productName = 'Slim Fit Trousers'),
 3, 'Good stretch fabric, but runs slightly tight around the waist.'),

((SELECT userId FROM users WHERE userName = 'Ann'),
 (SELECT productId FROM products WHERE productName = 'Leather Loafers'),
 5, 'Look sharp with formal trousers and didn''t hurt my feet on day one.'),

((SELECT userId FROM users WHERE userName = 'Amie'),
 (SELECT productId FROM products WHERE productName = 'Laptop Backpack'),
 4, 'Plenty of room for my laptop and charger; zippers feel solid.'),

((SELECT userId FROM users WHERE userName = 'Stacy'),
 (SELECT productId FROM products WHERE productName = 'Fleece Hoodie'),
 4, 'Warm and heavy, perfect for cold mornings.');

SELECT * FROM categories;
SELECT * FROM order_items;
--SELECT * FROM orders;
SELECT * FROM payments;
SELECT * FROM products;
SELECT * FROM reviews;
SELECT * FROM users;
--DELETE FROM order_items;
SELECT * FROM cart;

CREATE TABLE users_backup AS SELECT * FROM users;
SELECT username,password  FROM users_backup; 
DROP TABLE users_backup;

SELECT u.username, COUNT (o.*) AS orders 
FROM users u 
LEFT JOIN orders o ON o.userid=u.userid
GROUP BY u.username;





