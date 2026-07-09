use cravix;

CREATE TABLE User (
    userId INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR(100),
    email VARCHAR(100),
    address VARCHAR(255),
    role VARCHAR(50),
    createDate DATETIME,
    lastLoginDate DATETIME
);
SHOW TABLES;
DESC user;

CREATE TABLE Restaurant (
    RestaurantID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(255),
    CuisineType VARCHAR(100),
    DeliveryTime INT,
    Address TEXT,
    AdminUserID INT,
    Rating DECIMAL(3,2),
    IsActive TINYINT(1),
    
    FOREIGN KEY (AdminUserID)
    REFERENCES User(UserID)
);
DESC Restaurant;

CREATE TABLE Menu (
    MenuID INT PRIMARY KEY AUTO_INCREMENT,
    RestaurantID INT,
    ItemName VARCHAR(255),
    Description TEXT,
    Price DECIMAL(10,2),
    IsAvailable TINYINT(1),
    Category VARCHAR(100),
    CreatedAt DATETIME,
    UpdatedAt DATETIME,
    DeletedAt DATETIME,

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurant(RestaurantID)
);

show tables;
DESC menu;

CREATE TABLE OrderTable (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT,
    RestaurantID INT,
    OrderDate DATETIME,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(50),
    PaymentMethod VARCHAR(50),

    FOREIGN KEY (UserID)
    REFERENCES User(UserID),

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurant(RestaurantID)
);

CREATE TABLE OrderItem (
    OrderItemID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    MenuID INT,
    Quantity INT,
    ItemTotal DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES OrderTable(OrderID),

    FOREIGN KEY (MenuID)
    REFERENCES Menu(MenuID)
);

SHOW TABLES;

SELECT * FROM Restaurant;

SELECT * FROM User;
INSERT INTO User
(username, password, email, address, role, createDate, lastLoginDate)
VALUES
('admin', 'admin123', 'admin@cravix.com',
 'Bangalore', 'ADMIN', NOW(), NOW());
SELECT * FROM User;


SELECT * FROM User;
SELECT * FROM Restaurant;
ALTER TABLE Restaurant
ADD ImagePath VARCHAR(255);




CREATE TABLE Collection (
    CollectionID INT PRIMARY KEY AUTO_INCREMENT,
    CollectionName VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    ImagePath VARCHAR(255),
    IsActive TINYINT(1) DEFAULT 1
);
 
 SELECT * FROM Collection;
 INSERT INTO Collection (CollectionName, Description, ImagePath, IsActive)
VALUES
('Top Restaurants', 'Explore the best restaurants near you.', 'images/top-restaurants.jpg', 1),

('Trending Cafes', 'Discover popular cafes for coffee and desserts.', 'images/trending-cafes.jpg', 1),

('Fine Dining', 'Experience premium restaurants and luxury dining.', 'images/fine-dining.jpg', 1),

('Family Restaurants', 'Perfect restaurants for family outings.', 'images/family-restaurants.jpg', 1),

('Street Food', 'Enjoy delicious street food and local favorites.', 'images/street-food.jpg', 1),

('Bakery & Desserts', 'Cakes, pastries, ice creams and sweets.', 'images/bakery-desserts.jpg', 1);


DESC Restaurant;

ALTER TABLE Restaurant
ADD CollectionID INT;

ALTER TABLE Restaurant
ADD CONSTRAINT FK_Restaurant_Collection
FOREIGN KEY (CollectionID)
REFERENCES Collection(CollectionID);

SELECT
    r.Name,
    c.CollectionName
FROM Restaurant r
JOIN Collection c
ON r.CollectionID = c.CollectionID;


DELETE FROM Restaurant
WHERE RestaurantID > 0;
ALTER TABLE Restaurant AUTO_INCREMENT = 1;


 
 SELECT * FROM Restaurant;

DELETE FROM Restaurant
WHERE RestaurantID > 0;
ALTER TABLE Restaurant AUTO_INCREMENT = 1;



SELECT RestaurantID, Name, ImagePath
FROM Restaurant;

SELECT * FROM Collection;

SELECT CollectionID, CollectionName
FROM Collection;

SELECT RestaurantID, Name, Rating, CollectionID
FROM Restaurant
WHERE CollectionID = 38;

DELETE FROM Restaurant
WHERE RestaurantID IN (140,141,142,143,144,145,146,147);

SELECT Name, CollectionID
FROM Restaurant
WHERE CollectionID = 37;

SELECT RestaurantID, Name, CollectionID
FROM Restaurant;

UPDATE Restaurant SET CollectionID = 37 WHERE RestaurantID = 132;
UPDATE Restaurant SET CollectionID = 37 WHERE RestaurantID = 133;
UPDATE Restaurant SET CollectionID = 37 WHERE RestaurantID = 134;
UPDATE Restaurant SET CollectionID = 37 WHERE RestaurantID = 135;
UPDATE Restaurant SET CollectionID = 37 WHERE RestaurantID = 136;
UPDATE Restaurant SET CollectionID = 37 WHERE RestaurantID = 137;
UPDATE Restaurant SET CollectionID = 37 WHERE RestaurantID = 138;
UPDATE Restaurant SET CollectionID = 37 WHERE RestaurantID = 139;

UPDATE Restaurant
SET CollectionID = 37
WHERE RestaurantID = 133;

DELETE FROM Restaurant
WHERE RestaurantID IN (129,130,131,148,149,150,151,152);

SELECT RestaurantID, Name, CollectionID
FROM Restaurant
ORDER BY CollectionID, RestaurantID;


SELECT RestaurantID, Name, ImagePath, CollectionID
FROM Restaurant;

SELECT * FROM Collection;

UPDATE Collection
SET ImagePath = 'images/top-restaurants.jpg'
WHERE CollectionID = 37;

UPDATE Collection
SET ImagePath = 'images/trending-cafes.jpg'
WHERE CollectionID = 38;

UPDATE Collection
SET ImagePath = 'images/fine-dining.jpg'
WHERE CollectionID = 39;

UPDATE Collection
SET ImagePath = 'images/family-restaurants.jpg'
WHERE CollectionID = 40;

UPDATE Collection
SET ImagePath = 'images/street-food.jpg'
WHERE CollectionID = 41;

UPDATE Collection
SET ImagePath = 'images/bakery-desserts.jpg'
WHERE CollectionID = 42;

SELECT CollectionID, CollectionName, ImagePath
FROM Collection;
SELECT * FROM Collection;

SELECT Name, COUNT(*) AS Total
FROM Restaurant
GROUP BY Name
HAVING COUNT(*) > 1;

SELECT RestaurantID, Name, CollectionID
FROM Restaurant
ORDER BY Name, RestaurantID;

DELETE FROM Restaurant
WHERE RestaurantID > 0;


ALTER TABLE Restaurant AUTO_INCREMENT = 1;

SELECT COUNT(*) FROM Restaurant;

INSERT INTO Restaurant
(Name, CuisineType, DeliveryTime, Address, AdminUserID, Rating, IsActive, ImagePath, CollectionID)
VALUES

('LUPA',
'Modern European',
40,
'MG Road, Bengaluru',
1,
4.3,
1,
'images/lupa.jpg',
37),

('Spice Terrace',
'North Indian',
45,
'JW Marriott Bengaluru, Vittal Mallya Road',
1,
4.3,
1,
'images/spiceterrace.jpg',
37),

('Khmer Kitchen',
'South East Asian, Cambodian',
35,
'697, 15th Cross Road, JP Nagar, Bengaluru',
1,
4.5,
1,
'images/khmerkitchen.jpg',
37),

('Shiro Bengaluru',
'Pan Asian, Japanese, Chinese',
45,
'222, Vittal Mallya Road, Bengaluru',
1,
4.4,
1,
'images/shiro.jpg',
37),

('The Fisherman''s Wharf',
'Goan, Seafood, Continental',
40,
'Sarjapur Road, Bengaluru',
1,
4.4,
1,
'images/fishermanswharf.jpg',
37),

('The Scene - Craft Kitchen & Bar',
'Fine Dining, Multi-Cuisine',
35,
'773, Outer Ring Road, 15th Cross Road, Bengaluru',
1,
4.4,
1,
'images/thescene.jpg',
37),

('Yuki - Pan Asian Kitchen & Bar',
'Pan Asian, Japanese, Chinese, Thai',
40,
'JP Nagar, Bengaluru',
1,
4.5,
1,
'images/yuki.jpg',
37),

('Karavalli - Vivanta',
'South Indian Coastal Cuisine',
45,
'66 Residency Road, Bengaluru',
1,
4.5,
1,
'images/karavalli.jpg',
37);

SELECT COUNT(*) FROM Restaurant;

SELECT RestaurantID, Name, CollectionID
FROM Restaurant;

INSERT INTO Restaurant
(Name, CuisineType, DeliveryTime, Address, AdminUserID, Rating, IsActive, ImagePath, CollectionID)
VALUES

('Coffea Koramangala',
'Cafe',
25,
'Koramangala, Bengaluru',
1,
4.6,
1,
'images/coffea.jpg',
38),

('Iris Café & Kitchen',
'Cafe, Continental',
30,
'JP Nagar, Bengaluru',
1,
4.5,
1,
'images/iriscafe.jpg',
38),

('Peep In Cafe',
'Cafe',
20,
'Koramangala, Bengaluru',
1,
4.6,
1,
'images/peepincafe.jpg',
38),

('Klayworkz Barista - KlayBar Art Cafe',
'Art Cafe',
30,
'JP Nagar, Bengaluru',
1,
4.7,
1,
'images/klayworkz.jpg',
38),

('Downtown Café',
'Cafe',
25,
'BTM Layout, Bengaluru',
1,
4.8,
1,
'images/downtowncafe.jpg',
38),

('Slurrp Cafe',
'Cafe',
20,
'BTM Layout, Bengaluru',
1,
4.8,
1,
'images/slurrpcafe.jpg',
38),

('Roastea',
'Tea & Cafe',
25,
'Koramangala, Bengaluru',
1,
4.6,
1,
'images/roastea.jpg',
38),

('Dyu Art Cafe',
'Art Cafe',
30,
'Koramangala, Bengaluru',
1,
4.4,
1,
'images/dyuartcafe.jpg',
38);

SELECT COUNT(*) FROM Restaurant;

INSERT INTO Restaurant
(Name, CuisineType, DeliveryTime, Address, AdminUserID, Rating, IsActive, ImagePath, CollectionID)
VALUES

('Farmlore',
'Fine Dining, Farm-to-Table',
45,
'Survey No.67, Bengaluru',
1,
4.7,
1,
'images/farmlore.jpg',
39),

('Jewel Sizzle - Luxury Dining',
'Multi-Cuisine',
40,
'24th Main Road, JP Nagar, Bengaluru',
1,
4.6,
1,
'images/jewelsizzle.jpg',
39),

('Roxie',
'Fine Dining',
35,
'Haralur Main Road, Bengaluru',
1,
4.4,
1,
'images/roxie.jpg',
39),

('Lotus Pavilion',
'Multi-Cuisine',
45,
'ITC Gardenia, Residency Road, Bengaluru',
1,
4.5,
1,
'images/lotuspavilion.jpg',
39),

('Salvadores Fine Dining',
'Mediterranean',
40,
'Bangalore Central Mall, Residency Road',
1,
4.3,
1,
'images/salvadores.jpg',
39),

('Le Cirque Signature',
'French, Italian',
50,
'The Leela Palace, HAL Airport Road',
1,
4.5,
1,
'images/lecirque.jpg',
39),

('Jamavar',
'Indian Fine Dining',
45,
'The Leela Palace, HAL Airport Road',
1,
4.5,
1,
'images/jamavar.jpg',
39),

('PHURR',
'Modern Indian',
35,
'Indiranagar, Bengaluru',
1,
4.9,
1,
'images/phurr.jpg',
39);

SELECT COUNT(*) FROM Restaurant;


INSERT INTO Restaurant
(Name, CuisineType, DeliveryTime, Address, AdminUserID, Rating, IsActive, ImagePath, CollectionID)
VALUES

('The Watering Hole BTM Layout',
'Multi-Cuisine',
35,
'57/5, 6th Cross Road, BTM Layout, Bengaluru',
1,
4.2,
1,
'images/thewateringhole.jpg',
40),

('Mahesh Lunch Home J P Nagar',
'Seafood, Indian',
40,
'Sri Krishna Arcade, JP Nagar, Bengaluru',
1,
4.3,
1,
'images/maheshlunchhome.jpg',
40),

('Castle Multi Cuisine Restaurant',
'Arabian, Indian, Chinese',
35,
'20th Main, Maruthi Nagar, Bengaluru',
1,
4.5,
1,
'images/castlemulticuisine.jpg',
40),

('Kababish Family Restaurant',
'Kerala, Indian',
30,
'7th Main Road, BTM Layout, Bengaluru',
1,
4.0,
1,
'images/kababish.jpg',
40),

('Guru Greens Garden Family Restaurant',
'Multi-Cuisine',
40,
'Bannerghatta Road, Bengaluru',
1,
4.1,
1,
'images/gurugreens.jpg',
40),

('Pasta Street - JP Nagar',
'Italian',
35,
'74, 15th Cross Road, JP Nagar, Bengaluru',
1,
4.4,
1,
'images/pastastreet.jpg',
40),

('Fattoush Multi-Cuisine Restaurant',
'Middle Eastern, Arabian',
40,
'212, Bannerghatta Road, Bengaluru',
1,
4.2,
1,
'images/fattoush.jpg',
40),

('Punjabi Swag',
'North Indian',
30,
'16th Main Road, BTM 2nd Stage, Bengaluru',
1,
4.1,
1,
'images/punjabiswag.jpg',
40);

UPDATE Collection
SET
    CollectionName = 'Pizza & Burgers',
    Description = 'Enjoy delicious pizzas, burgers, fries and fast food.',
    ImagePath = 'images/pizza-burger.jpg'
WHERE CollectionID = 41;

DELETE FROM Restaurant
WHERE CollectionID = 41;

INSERT INTO Restaurant
(Name, CuisineType, DeliveryTime, Rating, Address, ImagePath, IsActive, CollectionID)

VALUES

('Pizza Bakery',
'Pizza, Italian',
30,
4.7,
'Koramangala, Bengaluru',
'images/pizza-bakery.jpg',
1,
41),

('Dominos Pizza',
'Pizza',
25,
4.4,
'BTM Layout, Bengaluru',
'images/dominos.jpg',
1,
41),

('La Pinoz Pizza',
'Pizza',
30,
4.5,
'JP Nagar, Bengaluru',
'images/lapinoz.jpg',
1,
41),

('Burger Seigneur',
'Gourmet Burgers',
35,
4.8,
'Indiranagar, Bengaluru',
'images/burger-seigneur.jpg',
1,
41),

('Louis Burger',
'Burgers',
30,
4.7,
'HSR Layout, Bengaluru',
'images/louis-burger.jpg',
1,
41),

('Burger King',
'Burgers, Fast Food',
25,
4.3,
'Koramangala, Bengaluru',
'images/burger-king.jpg',
1,
41),

('Truffles',
'Burgers, Continental',
35,
4.8,
'St. Marks Road, Bengaluru',
'images/truffles.jpg',
1,
41),

('The Pizza Bakery',
'Wood Fired Pizza',
35,
4.8,
'Church Street, Bengaluru',
'images/the-pizza-bakery.jpg',
1,
41);

SELECT COUNT(*) FROM Restaurant;

INSERT INTO Restaurant
(Name, CuisineType, DeliveryTime, Address, AdminUserID, Rating, IsActive, ImagePath, CollectionID)
VALUES

('Theobroma Bakery and Cake Shop',
'Bakery, Desserts',
25,
'BTM Layout, Bengaluru',
1,
4.3,
1,
'images/theobroma.jpg',
42),

('Harley''s Ivory Lounge',
'Bakery, Cafe',
30,
'JP Nagar, Bengaluru',
1,
4.7,
1,
'images/harleysivory.jpg',
42),

('Bon Viveur Cakes & Cafe',
'Bakery, Cafe',
25,
'7th Main Road, JP Nagar, Bengaluru',
1,
4.7,
1,
'images/bonviveur.jpg',
42),

('Bonheur Bakehouse',
'Bakery',
20,
'17th Main Road, HSR Layout, Bengaluru',
1,
4.9,
1,
'images/bonheur.jpg',
42),

('2 Rabbits Bakes',
'Bakery, Cakes',
30,
'Koramangala, Bengaluru',
1,
4.5,
1,
'images/2rabbits.jpg',
42),

('Glen''s Bake House',
'Bakery, Cafe',
30,
'Jayanagar, Bengaluru',
1,
4.1,
1,
'images/glensbakehouse.jpg',
42),

('Liliyum Patisserie',
'Patisserie',
25,
'Lakshmi Layout, Bengaluru',
1,
4.9,
1,
'images/liliyum.jpg',
42),

('Crave By Leena',
'Bakery, Desserts',
30,
'80 Feet Road, Koramangala, Bengaluru',
1,
4.4,
1,
'images/cravebyleena.jpg',
42);

SELECT COUNT(*) FROM Restaurant;

SELECT CollectionID, COUNT(*) AS TotalRestaurants
FROM Restaurant
GROUP BY CollectionID
ORDER BY CollectionID;

DESC Menu;

ALTER TABLE Menu
ADD ImagePath VARCHAR(255);

SELECT COUNT(*) FROM menu;


INSERT INTO Menu
(RestaurantID, ItemName, Description, Price, ImagePath, IsAvailable, Category)
VALUES

(1,
'Truffle Mushroom Soup',
'Creamy mushroom soup infused with truffle oil.',
349.00,
'images/menu/truffle-mushroom-soup.jpg',
1,
'Soup'),

(1,
'Caesar Salad',
'Fresh lettuce, parmesan cheese, croutons and Caesar dressing.',
395.00,
'images/menu/caesar-salad.jpg',
1,
'Salad'),

(1,
'Grilled Cottage Cheese Steak',
'Herb-marinated cottage cheese served with grilled vegetables.',
499.00,
'images/menu/grilled-cottage-steak.jpg',
1,
'Main Course'),

(1,
'Alfredo Pasta',
'Creamy white sauce pasta served with garlic bread.',
529.00,
'images/menu/alfredo-pasta.jpg',
1,
'Pasta'),

(1,
'Margherita Pizza',
'Classic thin crust pizza topped with mozzarella and basil.',
549.00,
'images/menu/margherita-pizza.jpg',
1,
'Pizza'),

(1,
'Herb Grilled Vegetables',
'Seasonal vegetables grilled with herbs and olive oil.',
449.00,
'images/menu/grilled-vegetables.jpg',
1,
'Main Course'),

(1,
'Chocolate Lava Cake',
'Warm chocolate lava cake.',
299.00,
'images/menu/chocolate-lava-cake.jpg',
1,
'Dessert'),

(1,
'Fresh Lime Mojito',
'Refreshing lime and mint cooler.',
199.00,
'images/menu/fresh-lime-mojito.jpg',
1,
'Beverage');

SELECT *
FROM Menu
WHERE RestaurantID = 2;

INSERT INTO Menu
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath)
VALUES

(2,'Paneer Tikka',
'Chunks of cottage cheese marinated with spices and grilled to perfection.',
399.00,1,'Starter','images/paneer-tikka.jpg'),

(2,'Tandoori Chicken',
'Chicken marinated in yogurt and traditional Indian spices, roasted in a tandoor.',
499.00,1,'Starter','images/tandoori-chicken.jpg'),

(2,'Butter Chicken',
'Creamy tomato-based curry with tender grilled chicken pieces.',
549.00,1,'Main Course','images/butter-chicken.jpg'),

(2,'Dal Makhani',
'Slow-cooked black lentils finished with butter and fresh cream.',
349.00,1,'Main Course','images/dal-makhani.jpg'),

(2,'Garlic Naan',
'Soft Indian bread baked in a clay oven with garlic and butter.',
99.00,1,'Bread','images/garlic-naan.jpg'),

(2,'Vegetable Biryani',
'Fragrant basmati rice cooked with vegetables and aromatic spices.',
399.00,1,'Rice','images/veg-biryani.jpg'),

(2,'Gulab Jamun',
'Soft milk dumplings soaked in warm sugar syrup.',
149.00,1,'Dessert','images/gulab-jamun.jpg'),

(2,'Sweet Lassi',
'Traditional chilled yogurt drink flavored with sugar and cardamom.',
129.00,1,'Beverage','images/sweet-lassi.jpg');


SELECT UserID, Username, Email, Password
FROM User;

DESCRIBE User;


SELECT * FROM Menu WHERE RestaurantID = 3;

INSERT INTO Menu 
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath) 
VALUES 
(3, 'Fish Amok', 'Traditional Cambodian fish curry steamed in banana leaves.', 549.00, 1, 'Main Course', 'images/fish-amok.jpg'),
(3, 'Beef Lok Lak', 'Stir-fried marinated beef served with fresh vegetables and rice.', 599.00, 1, 'Main Course', 'images/beef-lok-lak.jpg'),
(3, 'Nom Banh Chok', 'Khmer noodles topped with green fish gravy and fresh herbs.', 449.00, 1, 'Noodles', 'images/nom-banh-chok.jpg'),
(3, 'Green Papaya Salad', 'Refreshing salad with shredded papaya, carrots, and sweet & sour dressing.', 299.00, 1, 'Salad', 'images/green-papaya-salad.jpg'),
(3, 'Khmer Red Curry', 'Rich coconut-based curry with chicken, potatoes, and beans.', 499.00, 1, 'Main Course', 'images/khmer-red-curry.jpg'),
(3, 'Spring Rolls', 'Crispy vegetable spring rolls served with sweet chili sauce.', 249.00, 1, 'Starter', 'images/khmer-spring-rolls.jpg'),
(3, 'Pumpkin Custard', 'Steamed pumpkin filled with sweet coconut custard.', 199.00, 1, 'Dessert', 'images/pumpkin-custard.jpg'),
(3, 'Lemongrass Tea', 'Refreshing iced tea infused with fresh lemongrass.', 149.00, 1, 'Beverage', 'images/lemongrass-tea.jpg');

SELECT * FROM Menu WHERE RestaurantID = 4;

INSERT INTO Menu 
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath) 
VALUES 
(4, 'Sushi Platter', 'Assorted premium sushi rolls with wasabi and pickled ginger.', 899.00, 1, 'Sushi', 'images/sushi-platter.jpg'),
(4, 'Dim Sum Basket', 'Steamed assorted dim sums filled with chicken and vegetables.', 499.00, 1, 'Dim Sum', 'images/dim-sum.jpg'),
(4, 'Miso Soup', 'Traditional Japanese soup with tofu and seaweed.', 299.00, 1, 'Soup', 'images/miso-soup.jpg'),
(4, 'Prawn Tempura', 'Crispy deep-fried prawns served with tempura sauce.', 649.00, 1, 'Appetizer', 'images/prawn-tempura.jpg'),
(4, 'Chicken Teriyaki', 'Grilled chicken glazed with sweet and savory teriyaki sauce.', 599.00, 1, 'Main Course', 'images/chicken-teriyaki.jpg'),
(4, 'Pad Thai Noodles', 'Stir-fried rice noodles with peanuts, tofu, and bean sprouts.', 449.00, 1, 'Noodles', 'images/pad-thai.jpg'),
(4, 'Matcha Cheesecake', 'Creamy cheesecake infused with premium matcha green tea.', 349.00, 1, 'Dessert', 'images/matcha-cheesecake.jpg'),
(4, 'Jasmine Tea', 'Aromatic traditional jasmine green tea.', 199.00, 1, 'Beverage', 'images/jasmine-tea.jpg');

SELECT * FROM Menu WHERE RestaurantID = 5;

INSERT INTO Menu 
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath) 
VALUES 
(5, 'Goan Fish Curry', 'Traditional Goan fish curry cooked with coconut milk and tamarind.', 549.00, 1, 'Main Course', 'images/goan-fish-curry.jpg'),
(5, 'Prawn Balchao', 'Spicy and tangy pickled prawns served with Goan bread.', 649.00, 1, 'Starter', 'images/prawn-balchao.jpg'),
(5, 'Chicken Cafreal', 'Chicken marinated in spicy green masala and pan-fried.', 499.00, 1, 'Starter', 'images/chicken-cafreal.jpg'),
(5, 'Butter Garlic Prawns', 'Jumbo prawns tossed in rich butter-garlic sauce.', 699.00, 1, 'Starter', 'images/butter-garlic-prawns.jpg'),
(5, 'Seafood Paella', 'Continental style rice dish packed with mixed seafood.', 799.00, 1, 'Main Course', 'images/seafood-paella.jpg'),
(5, 'Pork Vindaloo', 'Classic fiery and tangy Goan pork curry.', 599.00, 1, 'Main Course', 'images/pork-vindaloo.jpg'),
(5, 'Bebinca', 'Traditional Goan multi-layered sweet dessert.', 299.00, 1, 'Dessert', 'images/bebinca.jpg'),
(5, 'Kokum Cooler', 'Refreshing traditional coastal drink made from Kokum.', 149.00, 1, 'Beverage', 'images/kokum-cooler.jpg');

SELECT * FROM Menu WHERE RestaurantID = 6;

INSERT INTO Menu 
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath) 
VALUES 
(6, 'Burrata Salad', 'Fresh Italian burrata with heirloom tomatoes and basil pesto.', 499.00, 1, 'Salad', 'images/burrata-salad.jpg'),
(6, 'Truffle Edamame Dumplings', 'Delicate dumplings filled with edamame puree and truffle oil.', 549.00, 1, 'Starter', 'images/truffle-dumplings.jpg'),
(6, 'Herb Crusted Salmon', 'Norwegian salmon with a herb crust served with asparagus.', 999.00, 1, 'Main Course', 'images/herb-crusted-salmon.jpg'),
(6, 'Grilled Lamb Chops', 'New Zealand lamb chops with rosemary jus and mash.', 1099.00, 1, 'Main Course', 'images/grilled-lamb-chops.jpg'),
(6, 'Saffron Risotto', 'Creamy Italian arborio rice flavored with premium saffron.', 649.00, 1, 'Main Course', 'images/saffron-risotto.jpg'),
(6, 'Chicken Cordon Bleu', 'Breaded chicken breast stuffed with ham and melting cheese.', 699.00, 1, 'Main Course', 'images/chicken-cordon-bleu.jpg'),
(6, 'Classic Tiramisu', 'Authentic Italian coffee-flavored dessert with mascarpone.', 399.00, 1, 'Dessert', 'images/tiramisu.jpg'),
(6, 'Signature Mocktail', 'A refreshing blend of passion fruit, mint, and ginger.', 249.00, 1, 'Beverage', 'images/signature-mocktail.jpg');

SELECT * FROM Menu WHERE RestaurantID = 7;

INSERT INTO Menu 
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath) 
VALUES 
(7, 'Tom Yum Soup', 'Spicy and sour Thai soup with prawns and lemongrass.', 349.00, 1, 'Soup', 'images/tom-yum.jpg'),
(7, 'Som Tam Salad', 'Classic Thai spicy green papaya salad with roasted peanuts.', 299.00, 1, 'Salad', 'images/som-tam.jpg'),
(7, 'Spicy Tuna Roll', 'Fresh tuna sushi rolls topped with spicy mayo and tobiko.', 749.00, 1, 'Sushi', 'images/spicy-tuna-roll.jpg'),
(7, 'Chicken Yakitori', 'Japanese style grilled chicken skewers with teriyaki glaze.', 499.00, 1, 'Starter', 'images/chicken-yakitori.jpg'),
(7, 'Thai Green Curry', 'Authentic Thai curry with coconut milk, bamboo shoots, and basil.', 549.00, 1, 'Main Course', 'images/thai-green-curry.jpg'),
(7, 'Nasi Goreng', 'Indonesian fried rice topped with a sunny-side-up egg and chicken satay.', 599.00, 1, 'Main Course', 'images/nasi-goreng.jpg'),
(7, 'Matcha Mochi', 'Soft Japanese rice cake filled with sweet matcha paste.', 299.00, 1, 'Dessert', 'images/matcha-mochi.jpg'),
(7, 'Boba Thai Tea', 'Classic Thai iced tea with chewy tapioca pearls.', 249.00, 1, 'Beverage', 'images/boba-thai-tea.jpg');

SELECT * FROM Menu WHERE RestaurantID = 8;

INSERT INTO Menu 
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath) 
VALUES 
(8, 'Kane Rava Fry', 'Ladyfish coated with semolina and shallow fried in coconut oil.', 899.00, 1, 'Starter', 'images/kane-rava-fry.jpg'),
(8, 'Coorg Fried Pork', 'Traditional Pandi curry from Coorg with kachampuli extract.', 699.00, 1, 'Starter', 'images/coorg-pork.jpg'),
(8, 'Meen Gassi', 'Mangalorean style fish curry packed with coastal spices.', 749.00, 1, 'Main Course', 'images/meen-gassi.jpg'),
(8, 'Neer Dosa', 'Lacy, soft rice crepes from the Mangalore region (Set of 3).', 199.00, 1, 'Bread', 'images/neer-dosa.jpg'),
(8, 'Vegetable Stew', 'Mild coconut milk-based stew loaded with seasonal vegetables.', 449.00, 1, 'Main Course', 'images/vegetable-stew.jpg'),
(8, 'Appam', 'Fermented rice pancakes with soft centers and crispy edges (Set of 2).', 149.00, 1, 'Bread', 'images/appam.jpg'),
(8, 'Elaneer Payasam', 'Delicate South Indian dessert made with tender coconut and milk.', 349.00, 1, 'Dessert', 'images/elaneer-payasam.jpg'),
(8, 'Filter Coffee', 'Authentic South Indian degree filter coffee.', 199.00, 1, 'Beverage', 'images/filter-coffee.jpg');


DELETE FROM Menu
WHERE RestaurantID = 3
AND ItemName = 'Beef Lok Lak';

INSERT INTO Menu
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath)
VALUES
(3, 'Chicken Lok Lak', 'Stir-fried marinated chicken served with fresh vegetables and rice.', 549.00, 1, 'Main Course', 'images/chicken-lok-lak.jpg');


INSERT INTO Menu
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath)
VALUES


-- Coffea Koramangala
(9, 'Cappuccino', 'Classic espresso with steamed milk and foam.', 179.00, 1, 'Coffee', 'images/menu/cappuccino.jpg'),
(9, 'Cafe Latte', 'Smooth espresso blended with creamy steamed milk.', 189.00, 1, 'Coffee', 'images/menu/cafe-latte.jpg'),
(9, 'Cold Coffee', 'Chilled coffee blended with milk and ice cream.', 219.00, 1, 'Beverage', 'images/menu/cold-coffee.jpg'),
(9, 'Veg Club Sandwich', 'Triple-layer sandwich with vegetables, cheese and mayo.', 249.00, 1, 'Sandwich', 'images/menu/veg-club-sandwich.jpg'),
(9, 'Chicken Cheese Sandwich', 'Grilled sandwich filled with chicken, cheese and herbs.', 299.00, 1, 'Sandwich', 'images/menu/chicken-cheese-sandwich.jpg'),
(9, 'Penne Alfredo Pasta', 'Creamy white sauce pasta with herbs and parmesan.', 349.00, 1, 'Pasta', 'images/menu/penne-alfredo.jpg'),
(9, 'Chocolate Brownie', 'Rich chocolate brownie served warm.', 179.00, 1, 'Dessert', 'images/menu/chocolate-brownie.jpg'),
(9, 'Blueberry Cheesecake', 'Creamy cheesecake topped with blueberry compote.', 249.00, 1, 'Dessert', 'images/menu/blueberry-cheesecake.jpg'),

-- Iris Cafe & Kitchen
(10, 'Iris Special Coffee', 'Signature house coffee with a smooth roasted flavor.', 199.00, 1, 'Coffee', 'images/menu/iris-special-coffee.jpg'),
(10, 'Iced Americano', 'Espresso poured over chilled water and ice.', 169.00, 1, 'Coffee', 'images/menu/iced-americano.jpg'),
(10, 'Classic Pancakes', 'Soft pancakes served with maple syrup and butter.', 299.00, 1, 'Breakfast', 'images/menu/classic-pancakes.jpg'),
(10, 'English Breakfast Plate', 'Eggs, toast, baked beans, hash browns and grilled tomato.', 399.00, 1, 'Breakfast', 'images/menu/english-breakfast.jpg'),
(10, 'Grilled Chicken Burger', 'Juicy grilled chicken patty with lettuce, cheese and sauce.', 379.00, 1, 'Burger', 'images/menu/grilled-chicken-burger.jpg'),
(10, 'Veggie Supreme Pizza', 'Thin crust pizza with vegetables, mozzarella and herbs.', 429.00, 1, 'Pizza', 'images/menu/veggie-supreme-pizza.jpg'),
(10, 'Chocolate Waffle', 'Crispy waffle topped with chocolate sauce and cream.', 279.00, 1, 'Dessert', 'images/menu/chocolate-waffle.jpg'),
(10, 'Fresh Lime Soda', 'Refreshing lime soda served sweet or salted.', 129.00, 1, 'Beverage', 'images/menu/fresh-lime-soda.jpg'),

-- Peep In Cafe
(11, 'Espresso Shot', 'Strong single shot of freshly brewed espresso.', 129.00, 1, 'Coffee', 'images/menu/espresso-shot.jpg'),
(11, 'Hazelnut Cappuccino', 'Cappuccino flavored with rich hazelnut syrup.', 219.00, 1, 'Coffee', 'images/menu/hazelnut-cappuccino.jpg'),
(11, 'Oreo Shake', 'Thick milkshake blended with Oreo cookies.', 249.00, 1, 'Shake', 'images/menu/oreo-shake.jpg'),
(11, 'Peri Peri Fries', 'Crispy fries tossed with spicy peri peri seasoning.', 199.00, 1, 'Snack', 'images/menu/peri-peri-fries.jpg'),
(11, 'Cheese Garlic Bread', 'Toasted garlic bread topped with melted cheese.', 229.00, 1, 'Snack', 'images/menu/cheese-garlic-bread.jpg'),
(11, 'Mexican Veg Wrap', 'Tortilla wrap filled with spiced vegetables and sauces.', 279.00, 1, 'Wrap', 'images/menu/mexican-veg-wrap.jpg'),
(11, 'Chicken Nuggets', 'Crispy chicken nuggets served with dip.', 269.00, 1, 'Snack', 'images/menu/chicken-nuggets.jpg'),
(11, 'Brownie Sundae', 'Chocolate brownie served with ice cream and sauce.', 259.00, 1, 'Dessert', 'images/menu/brownie-sundae.jpg'),

-- Klayworkz Barista - KlayBar Art Cafe
(12, 'Art Cafe Cappuccino', 'Freshly brewed cappuccino served with latte art.', 199.00, 1, 'Coffee', 'images/menu/art-cafe-cappuccino.jpg'),
(12, 'Caramel Latte', 'Espresso with steamed milk and caramel flavor.', 229.00, 1, 'Coffee', 'images/menu/caramel-latte.jpg'),
(12, 'Hot Chocolate', 'Creamy hot chocolate topped with cocoa dust.', 219.00, 1, 'Beverage', 'images/menu/hot-chocolate.jpg'),
(12, 'Mushroom Cheese Toast', 'Toasted bread topped with mushrooms and melted cheese.', 269.00, 1, 'Snack', 'images/menu/mushroom-cheese-toast.jpg'),
(12, 'Paneer Tikka Sandwich', 'Grilled sandwich stuffed with paneer tikka and chutney.', 299.00, 1, 'Sandwich', 'images/menu/paneer-tikka-sandwich.jpg'),
(12, 'Arrabiata Pasta', 'Penne pasta tossed in spicy tomato sauce.', 349.00, 1, 'Pasta', 'images/menu/arrabiata-pasta.jpg'),
(12, 'Belgian Chocolate Cake', 'Moist chocolate cake with Belgian chocolate ganache.', 279.00, 1, 'Dessert', 'images/menu/belgian-chocolate-cake.jpg'),
(12, 'Mint Mojito', 'Refreshing mint and lime cooler.', 179.00, 1, 'Beverage', 'images/menu/mint-mojito.jpg'),

-- Downtown Cafe
(13, 'Downtown Cold Brew', 'Slow brewed cold coffee served chilled.', 229.00, 1, 'Coffee', 'images/menu/downtown-cold-brew.jpg'),
(13, 'Mocha Frappe', 'Cold blended coffee with chocolate and whipped cream.', 249.00, 1, 'Coffee', 'images/menu/mocha-frappe.jpg'),
(13, 'Masala Omelette Toast', 'Spiced omelette served with butter toast.', 249.00, 1, 'Breakfast', 'images/menu/masala-omelette-toast.jpg'),
(13, 'Loaded Nachos', 'Crispy nachos topped with cheese, salsa and jalapenos.', 299.00, 1, 'Snack', 'images/menu/loaded-nachos.jpg'),
(13, 'BBQ Chicken Wings', 'Chicken wings tossed in smoky BBQ sauce.', 349.00, 1, 'Starter', 'images/menu/bbq-chicken-wings.jpg'),
(13, 'Veg Cheese Burger', 'Vegetable patty burger with cheese and house sauce.', 299.00, 1, 'Burger', 'images/menu/veg-cheese-burger.jpg'),
(13, 'Red Velvet Pastry', 'Soft red velvet pastry with cream cheese frosting.', 199.00, 1, 'Dessert', 'images/menu/red-velvet-pastry.jpg'),
(13, 'Watermelon Cooler', 'Fresh watermelon drink with mint.', 169.00, 1, 'Beverage', 'images/menu/watermelon-cooler.jpg'),

-- Slurrp Cafe
(14, 'Slurrp Special Shake', 'Thick signature shake with chocolate and cream.', 249.00, 1, 'Shake', 'images/menu/slurrp-special-shake.jpg'),
(14, 'KitKat Shake', 'Creamy shake blended with KitKat chocolate.', 259.00, 1, 'Shake', 'images/menu/kitkat-shake.jpg'),
(14, 'Classic Cold Coffee', 'Chilled coffee blended with milk and ice.', 199.00, 1, 'Coffee', 'images/menu/classic-cold-coffee.jpg'),
(14, 'Veg Maggi', 'Classic masala Maggi cooked with vegetables.', 149.00, 1, 'Snack', 'images/menu/veg-maggi.jpg'),
(14, 'Cheese Maggi', 'Masala Maggi topped with melted cheese.', 179.00, 1, 'Snack', 'images/menu/cheese-maggi.jpg'),
(14, 'Crispy Corn', 'Golden fried corn tossed with spices.', 219.00, 1, 'Snack', 'images/menu/crispy-corn.jpg'),
(14, 'Chocolate Pancake', 'Soft pancake topped with chocolate sauce.', 229.00, 1, 'Dessert', 'images/menu/chocolate-pancake.jpg'),
(14, 'Lemon Iced Tea', 'Chilled lemon flavored iced tea.', 159.00, 1, 'Beverage', 'images/menu/lemon-iced-tea.jpg'),

-- Roastea
(15, 'Masala Chai', 'Traditional Indian tea brewed with spices.', 99.00, 1, 'Tea', 'images/menu/masala-chai.jpg'),
(15, 'Ginger Tea', 'Strong tea infused with fresh ginger.', 109.00, 1, 'Tea', 'images/menu/ginger-tea.jpg'),
(15, 'Classic Cappuccino', 'Espresso with steamed milk and foam.', 179.00, 1, 'Coffee', 'images/menu/classic-cappuccino.jpg'),
(15, 'Tandoori Paneer Sandwich', 'Grilled sandwich with smoky paneer filling.', 279.00, 1, 'Sandwich', 'images/menu/tandoori-paneer-sandwich.jpg'),
(15, 'Chicken Tikka Wrap', 'Wrap filled with spicy chicken tikka and sauces.', 329.00, 1, 'Wrap', 'images/menu/chicken-tikka-wrap.jpg'),
(15, 'Veg Hakka Noodles', 'Stir-fried noodles with vegetables and sauces.', 299.00, 1, 'Noodles', 'images/menu/veg-hakka-noodles.jpg'),
(15, 'Choco Chip Muffin', 'Soft muffin loaded with chocolate chips.', 149.00, 1, 'Dessert', 'images/menu/choco-chip-muffin.jpg'),
(15, 'Peach Iced Tea', 'Refreshing iced tea with peach flavor.', 169.00, 1, 'Beverage', 'images/menu/peach-iced-tea.jpg'),

-- Dyu Art Cafe
(16, 'Dyu Special Coffee', 'House special coffee brewed with premium beans.', 219.00, 1, 'Coffee', 'images/menu/dyu-special-coffee.jpg'),
(16, 'Vietnamese Cold Coffee', 'Strong chilled coffee with condensed milk.', 249.00, 1, 'Coffee', 'images/menu/vietnamese-cold-coffee.jpg'),
(16, 'Banana Pancakes', 'Soft pancakes topped with banana and syrup.', 299.00, 1, 'Breakfast', 'images/menu/banana-pancakes.jpg'),
(16, 'Pesto Pasta', 'Pasta tossed in basil pesto sauce with parmesan.', 399.00, 1, 'Pasta', 'images/menu/pesto-pasta.jpg'),
(16, 'Chicken Lasagna', 'Layered pasta baked with chicken, cheese and sauce.', 449.00, 1, 'Main Course', 'images/menu/chicken-lasagna.jpg'),
(16, 'Garden Fresh Pizza', 'Pizza topped with fresh vegetables and mozzarella.', 429.00, 1, 'Pizza', 'images/menu/garden-fresh-pizza.jpg'),
(16, 'Banoffee Pie', 'Pie made with banana, caramel and whipped cream.', 279.00, 1, 'Dessert', 'images/menu/banoffee-pie.jpg'),
(16, 'Strawberry Smoothie', 'Fresh strawberry smoothie blended with yogurt.', 229.00, 1, 'Beverage', 'images/menu/strawberry-smoothie.jpg');


SELECT * FROM Menu WHERE RestaurantID = 9;
SELECT * FROM Menu WHERE RestaurantID = 10;
SELECT * FROM Menu WHERE RestaurantID = 11;
SELECT * FROM Menu WHERE RestaurantID = 12;
SELECT * FROM Menu WHERE RestaurantID = 13;
SELECT * FROM Menu WHERE RestaurantID = 14;
SELECT * FROM Menu WHERE RestaurantID = 15;
SELECT * FROM Menu WHERE RestaurantID = 16;

SELECT * FROM Menu WHERE RestaurantID = 17;

INSERT INTO Menu
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath)
VALUES


-- Farmlore
(17, 'Farm Greens Salad', 'Fresh seasonal greens with citrus dressing and seeds.', 499.00, 1, 'Salad', 'images/menu/farm-greens-salad.jpg'),
(17, 'Charred Broccoli', 'Wood-fired broccoli with herb butter and almond crumble.', 599.00, 1, 'Starter', 'images/menu/charred-broccoli.jpg'),
(17, 'Smoked Pumpkin Soup', 'Creamy pumpkin soup with smoked spices.', 449.00, 1, 'Soup', 'images/menu/smoked-pumpkin-soup.jpg'),
(17, 'Herb Roasted Chicken', 'Roasted chicken served with farm vegetables and jus.', 899.00, 1, 'Main Course', 'images/menu/herb-roasted-chicken.jpg'),
(17, 'Wild Mushroom Risotto', 'Creamy risotto with wild mushrooms and parmesan.', 849.00, 1, 'Main Course', 'images/menu/wild-mushroom-risotto.jpg'),
(17, 'Grilled Fish Fillet', 'Fresh fish grilled with lemon butter sauce.', 999.00, 1, 'Main Course', 'images/menu/grilled-fish-fillet.jpg'),
(17, 'Honey Panna Cotta', 'Smooth panna cotta topped with honey and berries.', 399.00, 1, 'Dessert', 'images/menu/honey-panna-cotta.jpg'),
(17, 'Cucumber Basil Cooler', 'Refreshing cooler with cucumber, basil and lime.', 249.00, 1, 'Beverage', 'images/menu/cucumber-basil-cooler.jpg'),


-- Jewel Sizzle - Luxury Dining
(18, 'Paneer Shashlik Sizzler', 'Paneer cubes with grilled vegetables and sizzler sauce.', 699.00, 1, 'Sizzler', 'images/menu/paneer-shashlik-sizzler.jpg'),
(18, 'Chicken Steak Sizzler', 'Grilled chicken steak served on a hot sizzler plate.', 849.00, 1, 'Sizzler', 'images/menu/chicken-steak-sizzler.jpg'),
(18, 'Crispy Corn Pepper Salt', 'Golden fried corn tossed with pepper and spices.', 399.00, 1, 'Starter', 'images/menu/crispy-corn-pepper-salt.jpg'),
(18, 'Mutton Seekh Kebab', 'Juicy minced mutton kebabs cooked with Indian spices.', 699.00, 1, 'Starter', 'images/menu/mutton-seekh-kebab.jpg'),
(18, 'Veg Au Gratin', 'Baked vegetables in creamy cheese sauce.', 599.00, 1, 'Main Course', 'images/menu/veg-au-gratin.jpg'),
(18, 'Butter Garlic Prawns', 'Prawns tossed in rich butter garlic sauce.', 899.00, 1, 'Starter', 'images/menu/butter-garlic-prawns.jpg'),
(18, 'Sizzling Brownie', 'Warm brownie served with ice cream on a sizzling plate.', 349.00, 1, 'Dessert', 'images/menu/sizzling-brownie.jpg'),
(18, 'Blue Lagoon Mocktail', 'Refreshing blue curacao mocktail with lime soda.', 249.00, 1, 'Beverage', 'images/menu/blue-lagoon-mocktail.jpg'),

-- Roxie
(19, 'Burrata Caprese', 'Fresh burrata with tomatoes, basil and olive oil.', 699.00, 1, 'Salad', 'images/menu/burrata-caprese.jpg'),
(19, 'Truffle Fries', 'Crispy fries tossed with truffle oil and parmesan.', 399.00, 1, 'Starter', 'images/menu/truffle-fries.jpg'),
(19, 'Chicken Liver Pate', 'Smooth chicken liver pate served with toast.', 599.00, 1, 'Starter', 'images/menu/chicken-liver-pate.jpg'),
(19, 'Prawn Aglio Olio', 'Spaghetti tossed with prawns, garlic and olive oil.', 799.00, 1, 'Pasta', 'images/menu/prawn-aglio-olio.jpg'),
(19, 'Wood Fired Margherita', 'Classic wood-fired pizza with mozzarella and basil.', 649.00, 1, 'Pizza', 'images/menu/wood-fired-margherita.jpg'),
(19, 'Grilled Tenderloin Steak', 'Tenderloin steak served with mashed potatoes and sauce.', 1199.00, 1, 'Main Course', 'images/menu/grilled-tenderloin-steak.jpg'),
(19, 'Classic Tiramisu', 'Coffee-flavored Italian dessert with mascarpone.', 449.00, 1, 'Dessert', 'images/menu/classic-tiramisu.jpg'),
(19, 'Passion Fruit Cooler', 'Fresh passion fruit drink with mint and soda.', 299.00, 1, 'Beverage', 'images/menu/passion-fruit-cooler.jpg'),

-- Lotus Pavilion
(20, 'Tomato Basil Soup', 'Classic tomato soup with fresh basil.', 399.00, 1, 'Soup', 'images/menu/tomato-basil-soup.jpg'),
(20, 'Paneer Lababdar', 'Paneer cooked in rich tomato and cashew gravy.', 649.00, 1, 'Main Course', 'images/menu/paneer-lababdar.jpg'),
(20, 'Murgh Malai Tikka', 'Creamy chicken tikka marinated with cheese and spices.', 749.00, 1, 'Starter', 'images/menu/murgh-malai-tikka.jpg'),
(20, 'Thai Green Curry', 'Thai coconut curry served with steamed rice.', 799.00, 1, 'Main Course', 'images/menu/thai-green-curry.jpg'),
(20, 'Hyderabadi Mutton Biryani', 'Aromatic basmati rice cooked with tender mutton.', 899.00, 1, 'Rice', 'images/menu/hyderabadi-mutton-biryani.jpg'),
(20, 'Grilled Salmon', 'Salmon fillet served with lemon butter sauce.', 1299.00, 1, 'Main Course', 'images/menu/grilled-salmon.jpg'),
(20, 'Gulab Jamun Cheesecake', 'Fusion cheesecake inspired by gulab jamun.', 449.00, 1, 'Dessert', 'images/menu/gulab-jamun-cheesecake.jpg'),
(20, 'Virgin Mojito', 'Mint and lime cooler topped with soda.', 249.00, 1, 'Beverage', 'images/menu/virgin-mojito.jpg'),

-- Salvadores Fine Dining
(21, 'Greek Salad', 'Fresh cucumber, tomato, olives and feta cheese.', 499.00, 1, 'Salad', 'images/menu/greek-salad.jpg'),
(21, 'Hummus With Pita', 'Creamy hummus served with warm pita bread.', 449.00, 1, 'Starter', 'images/menu/hummus-with-pita.jpg'),
(21, 'Falafel Platter', 'Crispy falafel served with dips and salad.', 549.00, 1, 'Starter', 'images/menu/falafel-platter.jpg'),
(21, 'Chicken Shawarma Plate', 'Grilled chicken with pita, salad and garlic sauce.', 749.00, 1, 'Main Course', 'images/menu/chicken-shawarma-plate.jpg'),
(21, 'Lamb Kofta', 'Spiced lamb kofta served with rice and sauce.', 899.00, 1, 'Main Course', 'images/menu/lamb-kofta.jpg'),
(21, 'Seafood Paella', 'Mediterranean rice dish cooked with seafood.', 999.00, 1, 'Main Course', 'images/menu/seafood-paella.jpg'),
(21, 'Baklava', 'Layered pastry with nuts and honey syrup.', 349.00, 1, 'Dessert', 'images/menu/baklava.jpg'),
(21, 'Mint Lemonade', 'Chilled lemonade with fresh mint.', 199.00, 1, 'Beverage', 'images/menu/mint-lemonade.jpg'),

-- Le Cirque Signature
(22, 'French Onion Soup', 'Classic onion soup topped with toasted cheese.', 599.00, 1, 'Soup', 'images/menu/french-onion-soup.jpg'),
(22, 'Burrata Salad', 'Creamy burrata with cherry tomatoes and pesto.', 799.00, 1, 'Salad', 'images/menu/burrata-salad.jpg'),
(22, 'Truffle Mushroom Ravioli', 'Handmade ravioli filled with mushroom and truffle cream.', 999.00, 1, 'Pasta', 'images/menu/truffle-mushroom-ravioli.jpg'),
(22, 'Margherita Flatbread', 'Italian flatbread with tomato, mozzarella and basil.', 749.00, 1, 'Pizza', 'images/menu/margherita-flatbread.jpg'),
(22, 'Pan Seared Sea Bass', 'Sea bass served with lemon butter and vegetables.', 1399.00, 1, 'Main Course', 'images/menu/pan-seared-sea-bass.jpg'),
(22, 'Chicken Piccata', 'Chicken cooked with lemon caper butter sauce.', 1099.00, 1, 'Main Course', 'images/menu/chicken-piccata.jpg'),
(22, 'Creme Brulee', 'Classic French custard with caramelized sugar.', 499.00, 1, 'Dessert', 'images/menu/creme-brulee.jpg'),
(22, 'Sparkling Berry Cooler', 'Berry mocktail topped with sparkling soda.', 349.00, 1, 'Beverage', 'images/menu/sparkling-berry-cooler.jpg'),

-- Jamavar
(23, 'Subz Galouti Kebab', 'Soft vegetarian kebabs flavored with Indian spices.', 649.00, 1, 'Starter', 'images/menu/subz-galouti-kebab.jpg'),
(23, 'Murgh Tikka', 'Chicken marinated with spices and cooked in tandoor.', 799.00, 1, 'Starter', 'images/menu/murgh-tikka.jpg'),
(23, 'Dum Ka Murgh', 'Slow-cooked chicken curry with aromatic spices.', 899.00, 1, 'Main Course', 'images/menu/dum-ka-murgh.jpg'),
(23, 'Nalli Nihari', 'Slow-cooked lamb shank curry.', 1199.00, 1, 'Main Course', 'images/menu/nalli-nihari.jpg'),
(23, 'Dal Jamavar', 'Signature black lentils slow cooked overnight.', 699.00, 1, 'Main Course', 'images/menu/dal-jamavar.jpg'),
(23, 'Hyderabadi Biryani', 'Fragrant rice cooked with spices and tender meat.', 999.00, 1, 'Rice', 'images/menu/hyderabadi-biryani.jpg'),
(23, 'Kesari Phirni', 'Creamy rice pudding flavored with saffron.', 399.00, 1, 'Dessert', 'images/menu/kesari-phirni.jpg'),
(23, 'Aam Panna', 'Refreshing raw mango cooler with spices.', 249.00, 1, 'Beverage', 'images/menu/aam-panna.jpg'),

-- PHURR
(24, 'Avocado Papdi Chaat', 'Modern Indian chaat with avocado and crispy papdi.', 499.00, 1, 'Starter', 'images/menu/avocado-papdi-chaat.jpg'),
(24, 'Dahi Kebab', 'Soft yogurt kebabs served with mint chutney.', 549.00, 1, 'Starter', 'images/menu/dahi-kebab.jpg'),
(24, 'Butter Chicken Bao', 'Soft bao filled with creamy butter chicken.', 649.00, 1, 'Starter', 'images/menu/butter-chicken-bao.jpg'),
(24, 'Paneer Khurchan Tacos', 'Fusion tacos filled with spicy paneer khurchan.', 599.00, 1, 'Starter', 'images/menu/paneer-khurchan-tacos.jpg'),
(24, 'Jackfruit Biryani', 'Aromatic biryani cooked with tender jackfruit.', 749.00, 1, 'Rice', 'images/menu/jackfruit-biryani.jpg'),
(24, 'Lamb Rogan Josh', 'Kashmiri-style lamb curry with rich spices.', 999.00, 1, 'Main Course', 'images/menu/lamb-rogan-josh.jpg'),
(24, 'Filter Coffee Tiramisu', 'Modern dessert inspired by filter coffee and tiramisu.', 449.00, 1, 'Dessert', 'images/menu/filter-coffee-tiramisu.jpg'),
(24, 'Kokum Fizz', 'Tangy kokum mocktail with soda and mint.', 249.00, 1, 'Beverage', 'images/menu/kokum-fizz.jpg');



SELECT * FROM Menu WHERE RestaurantID = 18;
SELECT * FROM Menu WHERE RestaurantID = 19;
SELECT * FROM Menu WHERE RestaurantID = 20;
SELECT * FROM Menu WHERE RestaurantID = 21;
SELECT * FROM Menu WHERE RestaurantID = 22;
SELECT * FROM Menu WHERE RestaurantID = 23;
SELECT * FROM Menu WHERE RestaurantID = 24;


INSERT INTO Menu
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath)
VALUES

-- The Watering Hole BTM Layout
(25, 'Crispy Corn', 'Golden fried corn tossed with spices and herbs.', 249.00, 1, 'Starter', 'images/menu/crispy-corn.jpg'),
(25, 'Paneer Tikka', 'Cottage cheese cubes marinated and grilled with spices.', 349.00, 1, 'Starter', 'images/menu/paneer-tikka.jpg'),
(25, 'Chicken Lollipop', 'Crispy fried chicken wings served with spicy sauce.', 399.00, 1, 'Starter', 'images/menu/chicken-lollipop.jpg'),
(25, 'Veg Fried Rice', 'Rice stir-fried with vegetables and Chinese sauces.', 299.00, 1, 'Rice', 'images/menu/veg-fried-rice.jpg'),
(25, 'Butter Chicken', 'Chicken cooked in rich tomato butter gravy.', 499.00, 1, 'Main Course', 'images/menu/butter-chicken.jpg'),
(25, 'Paneer Butter Masala', 'Paneer cooked in creamy tomato-based gravy.', 399.00, 1, 'Main Course', 'images/menu/paneer-butter-masala.jpg'),
(25, 'Gulab Jamun', 'Soft milk dumplings soaked in sugar syrup.', 149.00, 1, 'Dessert', 'images/menu/gulab-jamun.jpg'),
(25, 'Fresh Lime Soda', 'Refreshing lime soda served sweet or salted.', 129.00, 1, 'Beverage', 'images/menu/fresh-lime-soda.jpg'),

-- Mahesh Lunch Home J P Nagar
(26, 'Prawn Ghee Roast', 'Prawns roasted with spicy coastal ghee masala.', 599.00, 1, 'Starter', 'images/menu/prawn-ghee-roast.jpg'),
(26, 'Fish Tawa Fry', 'Fresh fish marinated with spices and pan fried.', 549.00, 1, 'Starter', 'images/menu/fish-tawa-fry.jpg'),
(26, 'Crab Masala', 'Crab cooked in rich coastal-style masala.', 749.00, 1, 'Main Course', 'images/menu/crab-masala.jpg'),
(26, 'Chicken Sukka', 'Dry chicken preparation with coconut and spices.', 449.00, 1, 'Starter', 'images/menu/chicken-sukka.jpg'),
(26, 'Mangalorean Fish Curry', 'Fish cooked in tangy coconut-based curry.', 549.00, 1, 'Main Course', 'images/menu/mangalorean-fish-curry.jpg'),
(26, 'Neer Dosa', 'Soft rice crepes served as a coastal bread.', 159.00, 1, 'Bread', 'images/menu/neer-dosa.jpg'),
(26, 'Caramel Custard', 'Classic smooth custard topped with caramel.', 199.00, 1, 'Dessert', 'images/menu/caramel-custard.jpg'),
(26, 'Sol Kadhi', 'Refreshing kokum and coconut milk drink.', 149.00, 1, 'Beverage', 'images/menu/sol-kadhi.jpg'),

-- Castle Multi Cuisine Restaurant
(27, 'Chicken Shawarma', 'Arabian-style chicken roll with garlic sauce.', 199.00, 1, 'Starter', 'images/menu/chicken-shawarma.jpg'),
(27, 'Paneer Chilli', 'Paneer tossed with capsicum, onion and spicy sauce.', 299.00, 1, 'Starter', 'images/menu/paneer-chilli.jpg'),
(27, 'Arabian Grilled Chicken', 'Grilled chicken marinated with Arabian spices.', 499.00, 1, 'Main Course', 'images/menu/arabian-grilled-chicken.jpg'),
(27, 'Chicken Fried Rice', 'Rice tossed with chicken, vegetables and sauces.', 329.00, 1, 'Rice', 'images/menu/chicken-fried-rice.jpg'),
(27, 'Mutton Biryani', 'Fragrant rice cooked with tender mutton and spices.', 449.00, 1, 'Rice', 'images/menu/mutton-biryani.jpg'),
(27, 'Dal Fry', 'Yellow dal tempered with garlic and spices.', 249.00, 1, 'Main Course', 'images/menu/dal-fry.jpg'),
(27, 'Double Ka Meetha', 'Hyderabadi bread pudding with dry fruits.', 179.00, 1, 'Dessert', 'images/menu/double-ka-meetha.jpg'),
(27, 'Mint Lime Cooler', 'Chilled mint and lime drink.', 129.00, 1, 'Beverage', 'images/menu/mint-lime-cooler.jpg'),

-- Kababish Family Restaurant
(28, 'Kerala Parotta', 'Flaky layered parotta served hot.', 69.00, 1, 'Bread', 'images/menu/kerala-parotta.jpg'),
(28, 'Chicken Kabab', 'Crispy spicy chicken pieces deep fried.', 299.00, 1, 'Starter', 'images/menu/chicken-kabab.jpg'),
(28, 'Beef Fry', 'Kerala-style beef fry with coconut and curry leaves.', 399.00, 1, 'Starter', 'images/menu/beef-fry.jpg'),
(28, 'Chicken Curry', 'Homestyle chicken curry cooked with Indian spices.', 349.00, 1, 'Main Course', 'images/menu/chicken-curry.jpg'),
(28, 'Mutton Pepper Fry', 'Mutton tossed with pepper and curry leaves.', 499.00, 1, 'Starter', 'images/menu/mutton-pepper-fry.jpg'),
(28, 'Veg Meals', 'Rice served with sambar, rasam, vegetables and curd.', 199.00, 1, 'Meals', 'images/menu/veg-meals.jpg'),
(28, 'Payasam', 'Traditional Kerala sweet dessert made with milk and jaggery.', 129.00, 1, 'Dessert', 'images/menu/payasam.jpg'),
(28, 'Lime Juice', 'Fresh lime juice served chilled.', 99.00, 1, 'Beverage', 'images/menu/lime-juice.jpg'),

-- Guru Greens Garden Family Restaurant
(29, 'Veg Manchurian', 'Crispy vegetable balls tossed in Indo-Chinese sauce.', 279.00, 1, 'Starter', 'images/menu/veg-manchurian.jpg'),
(29, 'Tandoori Chicken', 'Chicken marinated with yogurt and spices, roasted in tandoor.', 499.00, 1, 'Starter', 'images/menu/tandoori-chicken.jpg'),
(29, 'Kadai Paneer', 'Paneer cooked with capsicum, onion and kadai masala.', 379.00, 1, 'Main Course', 'images/menu/kadai-paneer.jpg'),
(29, 'Chicken Hyderabadi', 'Spicy chicken curry cooked with herbs and masala.', 449.00, 1, 'Main Course', 'images/menu/chicken-hyderabadi.jpg'),
(29, 'Veg Biryani', 'Aromatic rice cooked with vegetables and spices.', 299.00, 1, 'Rice', 'images/menu/veg-biryani.jpg'),
(29, 'Butter Naan', 'Soft naan brushed with butter.', 79.00, 1, 'Bread', 'images/menu/butter-naan.jpg'),
(29, 'Ice Cream Sundae', 'Ice cream topped with syrup and nuts.', 179.00, 1, 'Dessert', 'images/menu/ice-cream-sundae.jpg'),
(29, 'Sweet Lassi', 'Chilled yogurt drink flavored with sugar.', 139.00, 1, 'Beverage', 'images/menu/sweet-lassi.jpg'),

-- Pasta Street - JP Nagar
(30, 'Bruschetta', 'Toasted bread topped with tomato, basil and olive oil.', 299.00, 1, 'Starter', 'images/menu/bruschetta.jpg'),
(30, 'Minestrone Soup', 'Italian vegetable soup with pasta and herbs.', 249.00, 1, 'Soup', 'images/menu/minestrone-soup.jpg'),
(30, 'Penne Arrabiata', 'Penne pasta tossed in spicy tomato sauce.', 399.00, 1, 'Pasta', 'images/menu/penne-arrabiata.jpg'),
(30, 'Spaghetti Aglio Olio', 'Spaghetti tossed with garlic, olive oil and chilli flakes.', 379.00, 1, 'Pasta', 'images/menu/spaghetti-aglio-olio.jpg'),
(30, 'Chicken Alfredo Pasta', 'Creamy white sauce pasta with chicken and parmesan.', 449.00, 1, 'Pasta', 'images/menu/chicken-alfredo-pasta.jpg'),
(30, 'Margherita Pizza', 'Classic pizza with tomato sauce, mozzarella and basil.', 429.00, 1, 'Pizza', 'images/menu/margherita-pizza.jpg'),
(30, 'Tiramisu', 'Coffee-flavored Italian dessert with mascarpone.', 299.00, 1, 'Dessert', 'images/menu/tiramisu.jpg'),
(30, 'Italian Lemon Soda', 'Sparkling lemon drink with Italian syrup.', 179.00, 1, 'Beverage', 'images/menu/italian-lemon-soda.jpg'),

-- Fattoush Multi-Cuisine Restaurant
(31, 'Fattoush Salad', 'Fresh salad with crispy pita and lemon dressing.', 299.00, 1, 'Salad', 'images/menu/fattoush-salad.jpg'),
(31, 'Hummus With Pita', 'Creamy chickpea dip served with pita bread.', 299.00, 1, 'Starter', 'images/menu/hummus-with-pita.jpg'),
(31, 'Falafel', 'Crispy chickpea patties served with tahini dip.', 249.00, 1, 'Starter', 'images/menu/falafel.jpg'),
(31, 'Chicken Shawarma Plate', 'Grilled chicken served with pita, salad and garlic sauce.', 449.00, 1, 'Main Course', 'images/menu/chicken-shawarma-plate.jpg'),
(31, 'Mandi Chicken', 'Arabian rice dish served with spiced chicken.', 599.00, 1, 'Rice', 'images/menu/mandi-chicken.jpg'),
(31, 'Mutton Seekh Kebab', 'Minced mutton kebabs grilled with spices.', 499.00, 1, 'Starter', 'images/menu/mutton-seekh-kebab.jpg'),
(31, 'Baklava', 'Layered pastry filled with nuts and honey syrup.', 249.00, 1, 'Dessert', 'images/menu/baklava.jpg'),
(31, 'Lemon Mint Juice', 'Refreshing lemon and mint drink.', 149.00, 1, 'Beverage', 'images/menu/lemon-mint-juice.jpg'),

-- Punjabi Swag
(32, 'Amritsari Paneer Tikka', 'Paneer cubes marinated with Punjabi spices and grilled.', 349.00, 1, 'Starter', 'images/menu/amritsari-paneer-tikka.jpg'),
(32, 'Tandoori Chicken', 'Chicken roasted in tandoor with spicy marinade.', 499.00, 1, 'Starter', 'images/menu/tandoori-chicken.jpg'),
(32, 'Chole Bhature', 'Spiced chickpea curry served with fluffy bhature.', 249.00, 1, 'Main Course', 'images/menu/chole-bhature.jpg'),
(32, 'Sarson Ka Saag', 'Mustard greens curry served with butter.', 349.00, 1, 'Main Course', 'images/menu/sarson-ka-saag.jpg'),
(32, 'Butter Chicken', 'Creamy Punjabi-style chicken curry.', 499.00, 1, 'Main Course', 'images/menu/butter-chicken.jpg'),
(32, 'Dal Makhani', 'Slow-cooked black lentils finished with butter and cream.', 329.00, 1, 'Main Course', 'images/menu/dal-makhani.jpg'),
(32, 'Phirni', 'Creamy rice pudding flavored with cardamom.', 149.00, 1, 'Dessert', 'images/menu/phirni.jpg'),
(32, 'Punjabi Lassi', 'Thick chilled yogurt drink served sweet.', 159.00, 1, 'Beverage', 'images/menu/punjabi-lassi.jpg');

INSERT INTO Menu
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath)
VALUES

-- Pizza Bakery
(33, 'Classic Margherita Pizza', 'Classic pizza topped with tomato sauce, mozzarella and basil.', 349.00, 1, 'Pizza', 'images/menu/classic-margherita-pizza.jpg'),
(33, 'Farmhouse Pizza', 'Pizza topped with capsicum, onion, tomato, corn and cheese.', 449.00, 1, 'Pizza', 'images/menu/farmhouse-pizza.jpg'),
(33, 'Chicken Pepperoni Pizza', 'Pizza loaded with chicken pepperoni and mozzarella.', 549.00, 1, 'Pizza', 'images/menu/chicken-pepperoni-pizza.jpg'),
(33, 'Garlic Bread With Cheese', 'Toasted garlic bread topped with melted cheese.', 199.00, 1, 'Side', 'images/menu/garlic-bread-with-cheese.jpg'),
(33, 'Peri Peri Fries', 'Crispy fries tossed with peri peri seasoning.', 179.00, 1, 'Side', 'images/menu/peri-peri-fries.jpg'),
(33, 'Penne Alfredo Pasta', 'Creamy white sauce pasta with herbs and parmesan.', 349.00, 1, 'Pasta', 'images/menu/penne-alfredo-pasta.jpg'),
(33, 'Choco Lava Cake', 'Warm chocolate cake with molten chocolate center.', 149.00, 1, 'Dessert', 'images/menu/choco-lava-cake.jpg'),
(33, 'Peach Iced Tea', 'Refreshing iced tea with peach flavor.', 149.00, 1, 'Beverage', 'images/menu/peach-iced-tea.jpg'),

-- Dominos Pizza
(34, 'Margherita Pizza', 'Cheesy classic pizza with tomato sauce and mozzarella.', 199.00, 1, 'Pizza', 'images/menu/margherita-pizza.jpg'),
(34, 'Farmhouse Pizza', 'Loaded vegetable pizza with onion, capsicum, tomato and mushroom.', 399.00, 1, 'Pizza', 'images/menu/farmhouse-pizza.jpg'),
(34, 'Peppy Paneer Pizza', 'Paneer cubes, capsicum and spicy seasoning on cheesy pizza.', 449.00, 1, 'Pizza', 'images/menu/peppy-paneer-pizza.jpg'),
(34, 'Chicken Dominator Pizza', 'Pizza loaded with chicken toppings and extra cheese.', 599.00, 1, 'Pizza', 'images/menu/chicken-dominator-pizza.jpg'),
(34, 'Stuffed Garlic Bread', 'Garlic bread stuffed with cheese and herbs.', 179.00, 1, 'Side', 'images/menu/stuffed-garlic-bread.jpg'),
(34, 'Taco Mexicana Veg', 'Crispy taco filled with Mexican-style veg patty and sauce.', 159.00, 1, 'Side', 'images/menu/taco-mexicana-veg.jpg'),
(34, 'Butterscotch Mousse Cake', 'Creamy butterscotch mousse dessert.', 129.00, 1, 'Dessert', 'images/menu/butterscotch-mousse-cake.jpg'),
(34, 'Coke', 'Chilled soft drink.', 79.00, 1, 'Beverage', 'images/menu/coke.jpg'),

-- La Pinoz Pizza
(35, 'La Pinoz Paneer Pizza', 'Pizza topped with paneer, onion, capsicum and cheese.', 429.00, 1, 'Pizza', 'images/menu/la-pinoz-paneer-pizza.jpg'),
(35, 'Cheese Burst Pizza', 'Pizza filled with extra molten cheese.', 499.00, 1, 'Pizza', 'images/menu/cheese-burst-pizza.jpg'),
(35, 'Chicken Tikka Pizza', 'Pizza topped with chicken tikka, onion and mozzarella.', 549.00, 1, 'Pizza', 'images/menu/chicken-tikka-pizza.jpg'),
(35, 'Garlic Breadsticks', 'Crispy garlic breadsticks served with dip.', 169.00, 1, 'Side', 'images/menu/garlic-breadsticks.jpg'),
(35, 'Cheesy Dip', 'Creamy cheese dip for sides and pizza.', 49.00, 1, 'Side', 'images/menu/cheesy-dip.jpg'),
(35, 'Baked Mac And Cheese', 'Macaroni baked with rich cheese sauce.', 299.00, 1, 'Pasta', 'images/menu/baked-mac-and-cheese.jpg'),
(35, 'Chocolate Brownie', 'Rich chocolate brownie served warm.', 149.00, 1, 'Dessert', 'images/menu/chocolate-brownie.jpg'),
(35, 'Lemon Iced Tea', 'Chilled tea with lemon flavor.', 139.00, 1, 'Beverage', 'images/menu/lemon-iced-tea.jpg'),

-- Burger Seigneur
(36, 'Classic Seigneur Burger', 'Gourmet burger with patty, cheese, lettuce and house sauce.', 399.00, 1, 'Burger', 'images/menu/classic-seigneur-burger.jpg'),
(36, 'Truffle Mushroom Burger', 'Burger with mushroom patty, truffle mayo and cheese.', 449.00, 1, 'Burger', 'images/menu/truffle-mushroom-burger.jpg'),
(36, 'Crispy Chicken Burger', 'Crispy chicken patty burger with lettuce and mayo.', 429.00, 1, 'Burger', 'images/menu/crispy-chicken-burger.jpg'),
(36, 'Lamb Cheese Burger', 'Juicy lamb patty burger with cheese and caramelized onions.', 549.00, 1, 'Burger', 'images/menu/lamb-cheese-burger.jpg'),
(36, 'Loaded Cheese Fries', 'Fries topped with cheese sauce and seasoning.', 249.00, 1, 'Side', 'images/menu/loaded-cheese-fries.jpg'),
(36, 'Chicken Popcorn', 'Crispy bite-sized chicken pieces served with dip.', 299.00, 1, 'Side', 'images/menu/chicken-popcorn.jpg'),
(36, 'Nutella Brownie', 'Chocolate brownie topped with Nutella.', 249.00, 1, 'Dessert', 'images/menu/nutella-brownie.jpg'),
(36, 'Classic Lemonade', 'Fresh lemon drink served chilled.', 149.00, 1, 'Beverage', 'images/menu/classic-lemonade.jpg'),

-- Louis Burger
(37, 'Louis Classic Burger', 'Signature burger with cheese, lettuce, tomato and house sauce.', 349.00, 1, 'Burger', 'images/menu/louis-classic-burger.jpg'),
(37, 'Smash Lamb Burger', 'Smash-style lamb burger with cheese and onions.', 499.00, 1, 'Burger', 'images/menu/smash-lamb-burger.jpg'),
(37, 'Korean Fried Chicken Burger', 'Crispy chicken burger tossed with Korean-style sauce.', 449.00, 1, 'Burger', 'images/menu/korean-fried-chicken-burger.jpg'),
(37, 'Veggie Cheese Burger', 'Vegetable patty burger with cheese and fresh toppings.', 299.00, 1, 'Burger', 'images/menu/veggie-cheese-burger.jpg'),
(37, 'Animal Style Fries', 'Fries topped with cheese, sauce and caramelized onions.', 279.00, 1, 'Side', 'images/menu/animal-style-fries.jpg'),
(37, 'Chicken Tenders', 'Crispy chicken tenders served with dip.', 349.00, 1, 'Side', 'images/menu/chicken-tenders.jpg'),
(37, 'Chocolate Chip Cookie', 'Fresh baked cookie loaded with chocolate chips.', 149.00, 1, 'Dessert', 'images/menu/chocolate-chip-cookie.jpg'),
(37, 'Iced Tea', 'Chilled refreshing iced tea.', 129.00, 1, 'Beverage', 'images/menu/iced-tea.jpg'),

-- Burger King
(38, 'Veg Whopper', 'Flame-grilled veg patty burger with fresh toppings.', 199.00, 1, 'Burger', 'images/menu/veg-whopper.jpg'),
(38, 'Chicken Whopper', 'Flame-grilled chicken burger with lettuce, onion and sauces.', 249.00, 1, 'Burger', 'images/menu/chicken-whopper.jpg'),
(38, 'Crispy Veg Burger', 'Crispy veg patty burger with mayo and lettuce.', 129.00, 1, 'Burger', 'images/menu/crispy-veg-burger.jpg'),
(38, 'Crispy Chicken Burger', 'Crispy chicken patty burger with mayo.', 169.00, 1, 'Burger', 'images/menu/crispy-chicken-burger.jpg'),
(38, 'King Fries', 'Crispy golden fries.', 119.00, 1, 'Side', 'images/menu/king-fries.jpg'),
(38, 'Chicken Fries', 'Crispy chicken fries served with dip.', 179.00, 1, 'Side', 'images/menu/chicken-fries.jpg'),
(38, 'Chocolate Sundae', 'Vanilla soft serve topped with chocolate sauce.', 119.00, 1, 'Dessert', 'images/menu/chocolate-sundae.jpg'),
(38, 'Pepsi', 'Chilled soft drink.', 79.00, 1, 'Beverage', 'images/menu/pepsi.jpg'),

-- Truffles
(39, 'All American Cheese Burger', 'Classic cheese burger with patty, lettuce and house sauce.', 349.00, 1, 'Burger', 'images/menu/all-american-cheese-burger.jpg'),
(39, 'Peri Peri Chicken Burger', 'Chicken burger with spicy peri peri sauce.', 379.00, 1, 'Burger', 'images/menu/peri-peri-chicken-burger.jpg'),
(39, 'Veg Steak Burger', 'Vegetable steak patty burger with cheese and sauce.', 299.00, 1, 'Burger', 'images/menu/veg-steak-burger.jpg'),
(39, 'Chicken Steak', 'Grilled chicken steak served with fries and sauce.', 499.00, 1, 'Main Course', 'images/menu/chicken-steak.jpg'),
(39, 'Creamy Alfredo Pasta', 'Pasta cooked in creamy white sauce.', 349.00, 1, 'Pasta', 'images/menu/creamy-alfredo-pasta.jpg'),
(39, 'Loaded Nachos', 'Nachos topped with cheese sauce, salsa and jalapenos.', 279.00, 1, 'Side', 'images/menu/loaded-nachos.jpg'),
(39, 'Death By Chocolate', 'Rich chocolate dessert layered with cake and ice cream.', 249.00, 1, 'Dessert', 'images/menu/death-by-chocolate.jpg'),
(39, 'Cold Coffee', 'Chilled coffee blended with milk and ice cream.', 179.00, 1, 'Beverage', 'images/menu/cold-coffee.jpg'),

-- The Pizza Bakery
(40, 'Wood Fired Margherita', 'Wood-fired pizza with tomato sauce, mozzarella and basil.', 499.00, 1, 'Pizza', 'images/menu/wood-fired-margherita.jpg'),
(40, 'Burrata Pizza', 'Wood-fired pizza topped with creamy burrata and basil.', 699.00, 1, 'Pizza', 'images/menu/burrata-pizza.jpg'),
(40, 'Truffle Mushroom Pizza', 'Pizza topped with mushrooms, truffle oil and cheese.', 649.00, 1, 'Pizza', 'images/menu/truffle-mushroom-pizza.jpg'),
(40, 'Pepperoni Pizza', 'Classic pepperoni pizza with mozzarella.', 699.00, 1, 'Pizza', 'images/menu/pepperoni-pizza.jpg'),
(40, 'Garlic Dough Balls', 'Soft baked dough balls tossed with garlic butter.', 249.00, 1, 'Side', 'images/menu/garlic-dough-balls.jpg'),
(40, 'Pesto Pasta', 'Pasta tossed with basil pesto and parmesan.', 449.00, 1, 'Pasta', 'images/menu/pesto-pasta.jpg'),
(40, 'Baked Cheesecake', 'Creamy baked cheesecake served with berry compote.', 299.00, 1, 'Dessert', 'images/menu/baked-cheesecake.jpg'),
(40, 'Berry Lemonade', 'Refreshing lemonade with mixed berry flavor.', 199.00, 1, 'Beverage', 'images/menu/berry-lemonade.jpg');


SELECT RestaurantID, Name, CollectionID
FROM Restaurant
WHERE RestaurantID BETWEEN 33 AND 40;

SELECT RestaurantID, Name
FROM Restaurant
WHERE Name IN (
'Pizza Bakery',
'Dominos Pizza',
'La Pinoz Pizza',
'Burger Seigneur',
'Louis Burger',
'Burger King',
'Truffles',
'The Pizza Bakery'
);

INSERT INTO Menu
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath)
VALUES

-- Pizza Bakery
(49, 'Classic Margherita Pizza', 'Classic pizza topped with tomato sauce, mozzarella and basil.', 349.00, 1, 'Pizza', 'images/menu/classic-margherita-pizza.jpg'),
(49, 'Farmhouse Pizza', 'Pizza topped with capsicum, onion, tomato, corn and cheese.', 449.00, 1, 'Pizza', 'images/menu/farmhouse-pizza.jpg'),
(49, 'Chicken Pepperoni Pizza', 'Pizza loaded with chicken pepperoni and mozzarella.', 549.00, 1, 'Pizza', 'images/menu/chicken-pepperoni-pizza.jpg'),
(49, 'Garlic Bread With Cheese', 'Toasted garlic bread topped with melted cheese.', 199.00, 1, 'Side', 'images/menu/garlic-bread-with-cheese.jpg'),
(49, 'Peri Peri Fries', 'Crispy fries tossed with peri peri seasoning.', 179.00, 1, 'Side', 'images/menu/peri-peri-fries.jpg'),
(49, 'Penne Alfredo Pasta', 'Creamy white sauce pasta with herbs and parmesan.', 349.00, 1, 'Pasta', 'images/menu/penne-alfredo-pasta.jpg'),
(49, 'Choco Lava Cake', 'Warm chocolate cake with molten chocolate center.', 149.00, 1, 'Dessert', 'images/menu/choco-lava-cake.jpg'),
(49, 'Peach Iced Tea', 'Refreshing iced tea with peach flavor.', 149.00, 1, 'Beverage', 'images/menu/peach-iced-tea.jpg'),

-- Dominos Pizza
(50, 'Margherita Pizza', 'Cheesy classic pizza with tomato sauce and mozzarella.', 199.00, 1, 'Pizza', 'images/menu/margherita-pizza.jpg'),
(50, 'Farmhouse Pizza', 'Loaded vegetable pizza with onion, capsicum, tomato and mushroom.', 399.00, 1, 'Pizza', 'images/menu/farmhouse-pizza.jpg'),
(50, 'Peppy Paneer Pizza', 'Paneer cubes, capsicum and spicy seasoning on cheesy pizza.', 449.00, 1, 'Pizza', 'images/menu/peppy-paneer-pizza.jpg'),
(50, 'Chicken Dominator Pizza', 'Pizza loaded with chicken toppings and extra cheese.', 599.00, 1, 'Pizza', 'images/menu/chicken-dominator-pizza.jpg'),
(50, 'Stuffed Garlic Bread', 'Garlic bread stuffed with cheese and herbs.', 179.00, 1, 'Side', 'images/menu/stuffed-garlic-bread.jpg'),
(50, 'Taco Mexicana Veg', 'Crispy taco filled with Mexican-style veg patty and sauce.', 159.00, 1, 'Side', 'images/menu/taco-mexicana-veg.jpg'),
(50, 'Butterscotch Mousse Cake', 'Creamy butterscotch mousse dessert.', 129.00, 1, 'Dessert', 'images/menu/butterscotch-mousse-cake.jpg'),
(50, 'Coke', 'Chilled soft drink.', 79.00, 1, 'Beverage', 'images/menu/coke.jpg'),

-- La Pinoz Pizza
(51, 'La Pinoz Paneer Pizza', 'Pizza topped with paneer, onion, capsicum and cheese.', 429.00, 1, 'Pizza', 'images/menu/la-pinoz-paneer-pizza.jpg'),
(51, 'Cheese Burst Pizza', 'Pizza filled with extra molten cheese.', 499.00, 1, 'Pizza', 'images/menu/cheese-burst-pizza.jpg'),
(51, 'Chicken Tikka Pizza', 'Pizza topped with chicken tikka, onion and mozzarella.', 549.00, 1, 'Pizza', 'images/menu/chicken-tikka-pizza.jpg'),
(51, 'Garlic Breadsticks', 'Crispy garlic breadsticks served with dip.', 169.00, 1, 'Side', 'images/menu/garlic-breadsticks.jpg'),
(51, 'Cheesy Dip', 'Creamy cheese dip for sides and pizza.', 49.00, 1, 'Side', 'images/menu/cheesy-dip.jpg'),
(51, 'Baked Mac And Cheese', 'Macaroni baked with rich cheese sauce.', 299.00, 1, 'Pasta', 'images/menu/baked-mac-and-cheese.jpg'),
(51, 'Chocolate Brownie', 'Rich chocolate brownie served warm.', 149.00, 1, 'Dessert', 'images/menu/chocolate-brownie.jpg'),
(51, 'Lemon Iced Tea', 'Chilled tea with lemon flavor.', 139.00, 1, 'Beverage', 'images/menu/lemon-iced-tea.jpg'),

-- Burger Seigneur
(52, 'Classic Seigneur Burger', 'Gourmet burger with patty, cheese, lettuce and house sauce.', 399.00, 1, 'Burger', 'images/menu/classic-seigneur-burger.jpg'),
(52, 'Truffle Mushroom Burger', 'Burger with mushroom patty, truffle mayo and cheese.', 449.00, 1, 'Burger', 'images/menu/truffle-mushroom-burger.jpg'),
(52, 'Crispy Chicken Burger', 'Crispy chicken patty burger with lettuce and mayo.', 429.00, 1, 'Burger', 'images/menu/crispy-chicken-burger.jpg'),
(52, 'Lamb Cheese Burger', 'Juicy lamb patty burger with cheese and caramelized onions.', 549.00, 1, 'Burger', 'images/menu/lamb-cheese-burger.jpg'),
(52, 'Loaded Cheese Fries', 'Fries topped with cheese sauce and seasoning.', 249.00, 1, 'Side', 'images/menu/loaded-cheese-fries.jpg'),
(52, 'Chicken Popcorn', 'Crispy bite-sized chicken pieces served with dip.', 299.00, 1, 'Side', 'images/menu/chicken-popcorn.jpg'),
(52, 'Nutella Brownie', 'Chocolate brownie topped with Nutella.', 249.00, 1, 'Dessert', 'images/menu/nutella-brownie.jpg'),
(52, 'Classic Lemonade', 'Fresh lemon drink served chilled.', 149.00, 1, 'Beverage', 'images/menu/classic-lemonade.jpg'),

-- Louis Burger
(53, 'Louis Classic Burger', 'Signature burger with cheese, lettuce, tomato and house sauce.', 349.00, 1, 'Burger', 'images/menu/louis-classic-burger.jpg'),
(53, 'Smash Lamb Burger', 'Smash-style lamb burger with cheese and onions.', 499.00, 1, 'Burger', 'images/menu/smash-lamb-burger.jpg'),
(53, 'Korean Fried Chicken Burger', 'Crispy chicken burger tossed with Korean-style sauce.', 449.00, 1, 'Burger', 'images/menu/korean-fried-chicken-burger.jpg'),
(53, 'Veggie Cheese Burger', 'Vegetable patty burger with cheese and fresh toppings.', 299.00, 1, 'Burger', 'images/menu/veggie-cheese-burger.jpg'),
(53, 'Animal Style Fries', 'Fries topped with cheese, sauce and caramelized onions.', 279.00, 1, 'Side', 'images/menu/animal-style-fries.jpg'),
(53, 'Chicken Tenders', 'Crispy chicken tenders served with dip.', 349.00, 1, 'Side', 'images/menu/chicken-tenders.jpg'),
(53, 'Chocolate Chip Cookie', 'Fresh baked cookie loaded with chocolate chips.', 149.00, 1, 'Dessert', 'images/menu/chocolate-chip-cookie.jpg'),
(53, 'Iced Tea', 'Chilled refreshing iced tea.', 129.00, 1, 'Beverage', 'images/menu/iced-tea.jpg'),

-- Burger King
(54, 'Veg Whopper', 'Flame-grilled veg patty burger with fresh toppings.', 199.00, 1, 'Burger', 'images/menu/veg-whopper.jpg'),
(54, 'Chicken Whopper', 'Flame-grilled chicken burger with lettuce, onion and sauces.', 249.00, 1, 'Burger', 'images/menu/chicken-whopper.jpg'),
(54, 'Crispy Veg Burger', 'Crispy veg patty burger with mayo and lettuce.', 129.00, 1, 'Burger', 'images/menu/crispy-veg-burger.jpg'),
(54, 'Crispy Chicken Burger', 'Crispy chicken patty burger with mayo.', 169.00, 1, 'Burger', 'images/menu/crispy-chicken-burger.jpg'),
(54, 'King Fries', 'Crispy golden fries.', 119.00, 1, 'Side', 'images/menu/king-fries.jpg'),
(54, 'Chicken Fries', 'Crispy chicken fries served with dip.', 179.00, 1, 'Side', 'images/menu/chicken-fries.jpg'),
(54, 'Chocolate Sundae', 'Vanilla soft serve topped with chocolate sauce.', 119.00, 1, 'Dessert', 'images/menu/chocolate-sundae.jpg'),
(54, 'Pepsi', 'Chilled soft drink.', 79.00, 1, 'Beverage', 'images/menu/pepsi.jpg'),

-- Truffles
(55, 'All American Cheese Burger', 'Classic cheese burger with patty, lettuce and house sauce.', 349.00, 1, 'Burger', 'images/menu/all-american-cheese-burger.jpg'),
(55, 'Peri Peri Chicken Burger', 'Chicken burger with spicy peri peri sauce.', 379.00, 1, 'Burger', 'images/menu/peri-peri-chicken-burger.jpg'),
(55, 'Veg Steak Burger', 'Vegetable steak patty burger with cheese and sauce.', 299.00, 1, 'Burger', 'images/menu/veg-steak-burger.jpg'),
(55, 'Chicken Steak', 'Grilled chicken steak served with fries and sauce.', 499.00, 1, 'Main Course', 'images/menu/chicken-steak.jpg'),
(55, 'Creamy Alfredo Pasta', 'Pasta cooked in creamy white sauce.', 349.00, 1, 'Pasta', 'images/menu/creamy-alfredo-pasta.jpg'),
(55, 'Loaded Nachos', 'Nachos topped with cheese sauce, salsa and jalapenos.', 279.00, 1, 'Side', 'images/menu/loaded-nachos.jpg'),
(55, 'Death By Chocolate', 'Rich chocolate dessert layered with cake and ice cream.', 249.00, 1, 'Dessert', 'images/menu/death-by-chocolate.jpg'),
(55, 'Cold Coffee', 'Chilled coffee blended with milk and ice cream.', 179.00, 1, 'Beverage', 'images/menu/cold-coffee.jpg'),

-- The Pizza Bakery
(56, 'Wood Fired Margherita', 'Wood-fired pizza with tomato sauce, mozzarella and basil.', 499.00, 1, 'Pizza', 'images/menu/wood-fired-margherita.jpg'),
(56, 'Burrata Pizza', 'Wood-fired pizza topped with creamy burrata and basil.', 699.00, 1, 'Pizza', 'images/menu/burrata-pizza.jpg'),
(56, 'Truffle Mushroom Pizza', 'Pizza topped with mushrooms, truffle oil and cheese.', 649.00, 1, 'Pizza', 'images/menu/truffle-mushroom-pizza.jpg'),
(56, 'Pepperoni Pizza', 'Classic pepperoni pizza with mozzarella.', 699.00, 1, 'Pizza', 'images/menu/pepperoni-pizza.jpg'),
(56, 'Garlic Dough Balls', 'Soft baked dough balls tossed with garlic butter.', 249.00, 1, 'Side', 'images/menu/garlic-dough-balls.jpg'),
(56, 'Pesto Pasta', 'Pasta tossed with basil pesto and parmesan.', 449.00, 1, 'Pasta', 'images/menu/pesto-pasta.jpg'),
(56, 'Baked Cheesecake', 'Creamy baked cheesecake served with berry compote.', 299.00, 1, 'Dessert', 'images/menu/baked-cheesecake.jpg'),
(56, 'Berry Lemonade', 'Refreshing lemonade with mixed berry flavor.', 199.00, 1, 'Beverage', 'images/menu/berry-lemonade.jpg');

SELECT RestaurantID, COUNT(*) AS MenuItems
FROM Menu
WHERE RestaurantID BETWEEN 49 AND 56
GROUP BY RestaurantID;

INSERT INTO Menu
(RestaurantID, ItemName, Description, Price, IsAvailable, Category, ImagePath)
VALUES

-- Theobroma Bakery and Cake Shop
(41, 'Dutch Truffle Pastry', 'Rich chocolate pastry layered with smooth truffle cream.', 149.00, 1, 'Pastry', 'images/menu/dutch-truffle-pastry.jpg'),
(41, 'Red Velvet Cupcake', 'Soft red velvet cupcake topped with cream cheese frosting.', 129.00, 1, 'Cupcake', 'images/menu/red-velvet-cupcake.jpg'),
(41, 'Chocolate Brownie', 'Dense and fudgy chocolate brownie.', 119.00, 1, 'Brownie', 'images/menu/chocolate-brownie.jpg'),
(41, 'Butter Croissant', 'Flaky baked croissant made with butter.', 149.00, 1, 'Bakery', 'images/menu/butter-croissant.jpg'),
(41, 'Chicken Puff', 'Flaky puff pastry filled with spiced chicken.', 129.00, 1, 'Snack', 'images/menu/chicken-puff.jpg'),
(41, 'Veg Quiche', 'Savory tart filled with vegetables and cheese.', 199.00, 1, 'Snack', 'images/menu/veg-quiche.jpg'),
(41, 'Fresh Fruit Tart', 'Crisp tart shell topped with custard and fresh fruits.', 179.00, 1, 'Dessert', 'images/menu/fresh-fruit-tart.jpg'),
(41, 'Cold Coffee', 'Chilled coffee blended with milk and ice.', 159.00, 1, 'Beverage', 'images/menu/cold-coffee.jpg'),

-- Harley's Ivory Lounge
(42, 'Ivory Chocolate Cake', 'Signature chocolate cake with rich ganache.', 249.00, 1, 'Cake', 'images/menu/ivory-chocolate-cake.jpg'),
(42, 'Blueberry Cheesecake', 'Creamy cheesecake topped with blueberry compote.', 279.00, 1, 'Cheesecake', 'images/menu/blueberry-cheesecake.jpg'),
(42, 'Almond Croissant', 'Flaky croissant filled with almond cream.', 199.00, 1, 'Bakery', 'images/menu/almond-croissant.jpg'),
(42, 'Cream Cheese Bagel', 'Toasted bagel served with cream cheese.', 229.00, 1, 'Bakery', 'images/menu/cream-cheese-bagel.jpg'),
(42, 'Chicken Croissant Sandwich', 'Croissant sandwich filled with chicken and cheese.', 299.00, 1, 'Sandwich', 'images/menu/chicken-croissant-sandwich.jpg'),
(42, 'Paneer Puff', 'Flaky puff stuffed with spiced paneer filling.', 129.00, 1, 'Snack', 'images/menu/paneer-puff.jpg'),
(42, 'Belgian Hot Chocolate', 'Thick and creamy Belgian-style hot chocolate.', 229.00, 1, 'Beverage', 'images/menu/belgian-hot-chocolate.jpg'),
(42, 'Iced Mocha', 'Chilled coffee blended with chocolate flavor.', 219.00, 1, 'Beverage', 'images/menu/iced-mocha.jpg'),

-- Bon Viveur Cakes & Cafe
(43, 'Chocolate Mud Cake', 'Dense chocolate cake with rich frosting.', 249.00, 1, 'Cake', 'images/menu/chocolate-mud-cake.jpg'),
(43, 'Lotus Biscoff Cheesecake', 'Creamy cheesecake with Lotus Biscoff crumble.', 299.00, 1, 'Cheesecake', 'images/menu/lotus-biscoff-cheesecake.jpg'),
(43, 'Vanilla Cupcake', 'Soft vanilla cupcake topped with buttercream.', 119.00, 1, 'Cupcake', 'images/menu/vanilla-cupcake.jpg'),
(43, 'Nutella Brownie', 'Chocolate brownie topped with Nutella.', 179.00, 1, 'Brownie', 'images/menu/nutella-brownie.jpg'),
(43, 'Veg Cheese Sandwich', 'Grilled sandwich with vegetables and cheese.', 229.00, 1, 'Sandwich', 'images/menu/veg-cheese-sandwich.jpg'),
(43, 'Chicken Mayo Sandwich', 'Sandwich filled with chicken mayo and lettuce.', 249.00, 1, 'Sandwich', 'images/menu/chicken-mayo-sandwich.jpg'),
(43, 'Cappuccino', 'Espresso with steamed milk and foam.', 169.00, 1, 'Coffee', 'images/menu/cappuccino.jpg'),
(43, 'Strawberry Milkshake', 'Milkshake blended with strawberry flavor.', 199.00, 1, 'Beverage', 'images/menu/strawberry-milkshake.jpg'),

-- Bonheur Bakehouse
(44, 'Classic Butter Croissant', 'Flaky French-style butter croissant.', 179.00, 1, 'Bakery', 'images/menu/classic-butter-croissant.jpg'),
(44, 'Pain Au Chocolat', 'Flaky pastry filled with chocolate.', 199.00, 1, 'Bakery', 'images/menu/pain-au-chocolat.jpg'),
(44, 'Cinnamon Roll', 'Soft roll with cinnamon sugar and glaze.', 179.00, 1, 'Bakery', 'images/menu/cinnamon-roll.jpg'),
(44, 'Sourdough Toast', 'Toasted sourdough served with butter.', 199.00, 1, 'Bakery', 'images/menu/sourdough-toast.jpg'),
(44, 'Ham And Cheese Croissant', 'Croissant filled with ham and melted cheese.', 299.00, 1, 'Sandwich', 'images/menu/ham-and-cheese-croissant.jpg'),
(44, 'Lemon Tart', 'Buttery tart filled with tangy lemon curd.', 229.00, 1, 'Dessert', 'images/menu/lemon-tart.jpg'),
(44, 'Americano', 'Black coffee made with espresso and hot water.', 149.00, 1, 'Coffee', 'images/menu/americano.jpg'),
(44, 'Iced Latte', 'Chilled espresso mixed with milk.', 189.00, 1, 'Coffee', 'images/menu/iced-latte.jpg'),

-- 2 Rabbits Bakes
(45, 'Carrot Cake Slice', 'Moist carrot cake with cream cheese frosting.', 199.00, 1, 'Cake', 'images/menu/carrot-cake-slice.jpg'),
(45, 'Chocolate Cupcake', 'Chocolate cupcake topped with frosting.', 129.00, 1, 'Cupcake', 'images/menu/chocolate-cupcake.jpg'),
(45, 'Banana Bread', 'Soft banana loaf slice baked fresh.', 149.00, 1, 'Bakery', 'images/menu/banana-bread.jpg'),
(45, 'Double Chocolate Cookie', 'Cookie loaded with chocolate chunks.', 99.00, 1, 'Cookie', 'images/menu/double-chocolate-cookie.jpg'),
(45, 'Blueberry Muffin', 'Soft muffin baked with blueberries.', 149.00, 1, 'Muffin', 'images/menu/blueberry-muffin.jpg'),
(45, 'Cheese Garlic Bun', 'Baked bun stuffed with cheese and garlic butter.', 129.00, 1, 'Bakery', 'images/menu/cheese-garlic-bun.jpg'),
(45, 'Hot Chocolate', 'Creamy chocolate drink served hot.', 179.00, 1, 'Beverage', 'images/menu/hot-chocolate.jpg'),
(45, 'Cold Coffee', 'Chilled coffee blended with milk.', 159.00, 1, 'Beverage', 'images/menu/cold-coffee.jpg'),

-- Glen's Bake House
(46, 'Red Velvet Cake Slice', 'Soft red velvet cake with cream cheese frosting.', 199.00, 1, 'Cake', 'images/menu/red-velvet-cake-slice.jpg'),
(46, 'Belgian Chocolate Cupcake', 'Chocolate cupcake topped with Belgian chocolate frosting.', 149.00, 1, 'Cupcake', 'images/menu/belgian-chocolate-cupcake.jpg'),
(46, 'Classic Cheesecake', 'Creamy baked cheesecake with biscuit base.', 249.00, 1, 'Cheesecake', 'images/menu/classic-cheesecake.jpg'),
(46, 'Chicken Sausage Roll', 'Flaky roll filled with chicken sausage.', 179.00, 1, 'Snack', 'images/menu/chicken-sausage-roll.jpg'),
(46, 'Veg Puff', 'Crispy puff filled with spiced vegetables.', 99.00, 1, 'Snack', 'images/menu/veg-puff.jpg'),
(46, 'Garlic Bread', 'Toasted bread with garlic butter.', 149.00, 1, 'Snack', 'images/menu/garlic-bread.jpg'),
(46, 'Cappuccino', 'Fresh espresso with steamed milk and foam.', 179.00, 1, 'Coffee', 'images/menu/cappuccino.jpg'),
(46, 'Chocolate Milkshake', 'Thick milkshake blended with chocolate.', 219.00, 1, 'Beverage', 'images/menu/chocolate-milkshake.jpg'),

-- Liliyum Patisserie
(47, 'Raspberry Macaron', 'Delicate almond macaron with raspberry filling.', 99.00, 1, 'Macaron', 'images/menu/raspberry-macaron.jpg'),
(47, 'Chocolate Eclair', 'Choux pastry filled with cream and topped with chocolate.', 179.00, 1, 'Patisserie', 'images/menu/chocolate-eclair.jpg'),
(47, 'Opera Cake', 'Layered French cake with coffee and chocolate.', 299.00, 1, 'Cake', 'images/menu/opera-cake.jpg'),
(47, 'Mango Entremet', 'Elegant mango mousse dessert with sponge base.', 329.00, 1, 'Dessert', 'images/menu/mango-entremet.jpg'),
(47, 'Strawberry Tart', 'Tart filled with cream and fresh strawberries.', 249.00, 1, 'Dessert', 'images/menu/strawberry-tart.jpg'),
(47, 'Butter Croissant', 'Flaky butter croissant baked fresh.', 179.00, 1, 'Bakery', 'images/menu/butter-croissant.jpg'),
(47, 'Cafe Latte', 'Espresso mixed with steamed milk.', 189.00, 1, 'Coffee', 'images/menu/cafe-latte.jpg'),
(47, 'Rose Iced Tea', 'Refreshing iced tea with rose flavor.', 169.00, 1, 'Beverage', 'images/menu/rose-iced-tea.jpg'),

-- Crave By Leena
(48, 'Chocolate Truffle Cake', 'Rich chocolate cake layered with truffle cream.', 249.00, 1, 'Cake', 'images/menu/chocolate-truffle-cake.jpg'),
(48, 'Biscoff Cupcake', 'Cupcake topped with Biscoff frosting and crumbs.', 149.00, 1, 'Cupcake', 'images/menu/biscoff-cupcake.jpg'),
(48, 'Fudge Brownie', 'Dense chocolate brownie with fudgy texture.', 149.00, 1, 'Brownie', 'images/menu/fudge-brownie.jpg'),
(48, 'New York Cheesecake', 'Classic baked cheesecake with biscuit crust.', 299.00, 1, 'Cheesecake', 'images/menu/new-york-cheesecake.jpg'),
(48, 'Lotus Jar Dessert', 'Layered dessert jar with Lotus Biscoff cream.', 229.00, 1, 'Dessert', 'images/menu/lotus-jar-dessert.jpg'),
(48, 'Cheese Croissant', 'Flaky croissant filled with cheese.', 199.00, 1, 'Bakery', 'images/menu/cheese-croissant.jpg'),
(48, 'Iced Coffee', 'Chilled coffee served over ice.', 179.00, 1, 'Coffee', 'images/menu/iced-coffee.jpg'),
(48, 'Blueberry Smoothie', 'Smoothie blended with blueberries and yogurt.', 229.00, 1, 'Beverage', 'images/menu/blueberry-smoothie.jpg');

CREATE TABLE Cart (
    CartID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL,
    MenuID INT NOT NULL,
    Quantity INT NOT NULL DEFAULT 1,
    AddedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_cart_user
        FOREIGN KEY (UserID)
        REFERENCES User(UserID)
        ON DELETE CASCADE,

    CONSTRAINT fk_cart_menu
        FOREIGN KEY (MenuID)
        REFERENCES Menu(MenuID)
        ON DELETE CASCADE
);

CREATE TABLE Payment (

    PaymentID INT PRIMARY KEY AUTO_INCREMENT,

    OrderID INT,

    UserID INT,

    Amount DECIMAL(10,2) NOT NULL,

    PaymentMethod VARCHAR(30) NOT NULL,

    TransactionID VARCHAR(100),

    PaymentStatus VARCHAR(30),

    PaymentDate DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (OrderID)
    REFERENCES OrderTable(OrderID),

    FOREIGN KEY (UserID)
    REFERENCES User(UserID)

);

