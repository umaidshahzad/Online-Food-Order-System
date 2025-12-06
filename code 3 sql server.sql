drop database ONLINE_FOOD_ORDER_SYSTEM;
CREATE DATABASE ONLINE_FOOD_ORDER_SYSTEM;
USE ONLINE_FOOD_ORDER_SYSTEM;
DROP TABLE Reviews;
DROP TABLE Delivery;
DROP TABLE Payments;
DROP TABLE OrderDetails;
DROP TABLE Orders;
DROP TABLE Users1;



CREATE TABLE Users1 (
    user_id INT PRIMARY KEY,  
    username VARCHAR(50),  
    email VARCHAR(100),  
    password VARCHAR(50),
    phone VARCHAR(11),
    Address VARCHAR(50)
);
-- Backup table contains the new entries of user login 
drop table Users1_Backup;
create table Users1_Backup(
user_id int,
user_name varchar(50),
email varchar(50),
Password varchar(50),
Phone varchar(11),
Date_Time DATETIME default getdate(),
Type varchar(50) check(Type in ('Insert','update','Delete')),
Address varchar(50)
);
-------------------------------------------------
drop table Restaurants1;
CREATE TABLE Restaurants1 (
    restaurant_id INT PRIMARY KEY,  
    restaurant_name VARCHAR(100) NOT NULL,  
    location VARCHAR(100) NOT NULL  
);
CREATE TABLE MenuItems (
    item_id INT PRIMARY KEY,  
    restaurant_id INT,  
    item_name VARCHAR(100),  
    price int,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants1(restaurant_id)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,  
    user_id INT,  
    restaurant_id INT,
    order_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users1(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants1(restaurant_id)
);
-- backup table for new orders 
drop table Orders_Backup;
create table Orders_Backup(
order_id int,
user_id int,
restaurant_id int,
order_date datetime default getdate(),
Type varchar(50) check(Type in ('Insert','update','Delete'))
);
---------------------------
CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY,  
    order_id INT,  
    item_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    user_id INT,
    payment_method VARCHAR(50),
    amount int,
    status VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (user_id) REFERENCES Users1(user_id)
);
-- backup table for new payments
create table Payments_Backup(
payment_id int,
order_id int,
user_id int,
Method varchar(50),
amount int,
status varchar(50),
Type varchar(50) check(Type in ('Insert','update','Delete')),
Date_Time datetime default getdate()
);

--------------------
CREATE TABLE Delivery (
    delivery_id INT PRIMARY KEY,
    order_id INT,
	user_id int,
    status VARCHAR(50),
    delivery_time TIME,
    delivery_boy VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
	FOREIGN KEY (user_id) REFERENCES Users1(user_id),
    Delivery_Address varchar(50) -- because address badal bhi skta hai 
);

CREATE TABLE Reviews (
    Review_id INT PRIMARY KEY,
    user_id INT,
    restaurant_id INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    FOREIGN KEY (user_id) REFERENCES Users1(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants1(restaurant_id)
);

INSERT INTO Users1 (user_id, username, email, password, phone, Address)  
VALUES  
(1, 'Umaid Shahzad', 'umaid@example.com', 'mypassword1', '3001234567', 'Ichra, Lahore'),  
(2, 'Ali Malik', 'ali.malik@example.com', 'securepass2', '3123456789', 'Gulberg, Lahore'),  
(3, 'Syed Hasnain Pasha', 'hasnain.pasha@example.com', 'strongpass3', '3214567890', 'DHA, Lahore'),  
(4, 'Sara Ahmed', 'sara.ahmed@example.com', 'passcode4', '3007654321', 'Faisal Town, Lahore'),  
(5, 'Bilal Hassan', 'bilal.hassan@example.com', 'qwerty5', '3119876543', 'Johar Town, Lahore'),  
(6, 'Hina Malik', 'hina.malik@example.com', '123password6', '3228765432', 'Model Town, Lahore'),  
(7, 'Zain Ul Abideen', 'zain.abideen@example.com', 'mypassword7', '3336543210', 'Cantt, Lahore'),  
(8, 'Farhan Tariq', 'farhan.tariq@example.com', 'adminpass8', '3445678912', 'Wapda Town, Lahore'),  
(9, 'Ayesha Khan', 'ayesha.khan@example.com', 'userpass9', '3092345678', 'Shadman, Lahore'),  
(10, 'Daniyal Aslam', 'daniyal.aslam@example.com', 'letmein10', '3105678901', 'Samanabad, Lahore');  

create table Users2(
user_id int,
Address varchar(50)
);
insert into Users2(user_id,Address) values
(1,'Ichra'),
(1,'Lahore'),
(2,'Gulberg'),
(2,'Lahore'),
(3,'DHA'),
(3,'Lahore'),
(4,'Faisal Town'),
(4,'Lahore'),
(5,'Johar Town'),
(5,'Lahore'),
(6,'Model Town'),
(6,'Lahore'),
(7,'Cantt'),
(7,'Lahore'),
(8,'Wapda Town'),
(8,'Lahore'),
(9,'Shadman'),
(9,'Lahore'),
(10,'Samanabad'),
(10,'Lahore');

select * from users2;
select Address from Users2 where user_id=3;


SELECT * FROM Users1;

-- find specific user
SELECT user_id, username FROM Users1
WHERE email='ali.malik@example.com';


 -- Update user details (password, email, phone, address)
 update Users1
 set password='Hello123@' , email='Hello123@gmail.com'
 where user_id=4;
 
 
 -- delete specific user account
 delete from Users1 where user_id=10;
  
 
 
 

INSERT INTO Restaurants1 (restaurant_id, restaurant_name, location)  
VALUES  
(101, 'KFC', 'Gulberg, Lahore'),  
(102, 'McDonalds', 'Johar Town, Lahore'),  
(103, 'Hardees', 'DHA, Lahore'),  
(104, 'Subway', 'Wapda Town, Lahore'),  
(105, 'Domino\s Pizza', 'Cantt, Lahore'),  
(106, 'Nando\s', 'Model Town, Lahore'),  
(107, 'Howdy', 'Faisal Town, Lahore'),  
(108, 'Burger King', 'Shadman, Lahore'),  
(109, 'Tayto', 'Samanabad, Lahore'),  
(110, 'Johnny & Jugnu', 'Ichra, Lahore');

create table Restaurants2 (
restaurant_id int  ,
location varchar(50)
);
insert into Restaurants2 values
(101,'Gulberg'),
(101,'Lahore'),
(102,'Johar Town'),
(102,'Lahore'),
(103,'DHA'),
(103,'lahore'),
(104,'Wapda town'),
(104,'lahore'),
(105,'Cantt'),
(105,'lahore'),
(106,'Model Town'),
(106,'lahore'),
(107,'Faisal Town'),
(107,'lahore'),
(108,'Shadman'),
(108,'lahore'),
(109,'Samanabad'),
(109,'lahore'),
(110,'Ichra'),
(110,'lahore');

select location from Restaurants2 where restaurant_id=102;


select* from Restaurants1;
 -- find specific restaurant
 
 select restaurant_name
 from Restaurants1 where location = 'DHA, Lahore';
 
 update Restaurants1
 set location ='Mustafabad , Lahore'
 where restaurant_id=105;
 
 
 
 -- Inserting data into MenuItems Table
INSERT INTO MenuItems (item_id, restaurant_id, item_name, price)  
VALUES  
(1, 101, 'Zinger Burger', 750.00),  
(2, 102, 'Big Mac', 900.00),  
(3, 103, 'Mushroom Swiss Burger', 950.00),  
(4, 104, 'Chicken Teriyaki Sub', 850.00),  
(5, 105, 'BBQ Chicken Pizza', 1300.00),  
(6, 106, 'Peri Peri Chicken', 1450.00),  
(7, 107, 'Beef Steak Burger', 1050.00),  
(8, 108, 'Whopper', 1100.00),  
(9, 109, 'Loaded Fries', 600.00),  
(10, 110, 'Garlic Mayo Wrap', 500.00);


select * from MenuItems;

select restaurant_id,price from MenuItems
where item_name='BBQ Chicken Pizza';

update MenuItems
set price=1800 
where item_id=8;

delete from MenuItems where item_id=6;

-- create ordering 
-- for example user id 2  ne 102  restaurant id se order mngvaya hai  
INSERT INTO Orders (order_id, user_id, restaurant_id, order_date)  
VALUES  
(1001, 1, 101, '2025-03-19'),  
(1002, 2, 102, '2025-03-19'),  
(1003, 3, 103, '2025-03-20'),  
(1004, 4, 104, '2025-03-20'),  
(1005, 5, 105, '2025-03-21'),  
(1006, 6, 106, '2025-03-21'); 

select * from Orders;

INSERT INTO OrderDetails (order_detail_id, order_id, item_id, quantity)
VALUES
(1, 1001, 1, 5),
(2, 1002, 2, 8),
(3, 1003, 3, 2),
(4, 1004, 4, 3),
(5, 1005, 5, 7);

select * from OrderDetails;


-- find the details of those Users1 who have ordered from reastaurants
select top 1 MAX(OrderDetails.quantity),Orders.user_id,Orders.restaurant_id,Orders.order_date,
OrderDetails.order_id,OrderDetails.item_id,OrderDetails.quantity
from Orders 
inner join OrderDetails
on Orders.order_id=OrderDetails.order_id
group by Orders.user_id,Orders.restaurant_id,Orders.order_date,
OrderDetails.order_id,OrderDetails.item_id,OrderDetails.quantity
having quantity = max(OrderDetails.quantity)
;
--select MAX(OrderDetails.quantity),Users1.user_id

SELECT user_id from Users1 where user_id in
(select user_id from OrderDetails where (select max(OrderDetails.quantity) from OrderDetails )) ;


-- find specific user based on restaurant 



select Orders.user_id,Orders.restaurant_id,Orders.order_date,
OrderDetails.order_id,OrderDetails.item_id,OrderDetails.quantity
from Orders 
inner join OrderDetails
on Orders.order_id=OrderDetails.order_id
where Orders.restaurant_id=105 ;

-- delete specif order 
DELETE FROM Orders WHERE order_id=1003;

-- update item quantity 

update OrderDetails
set quantity=12
where order_id=1003;

-- delete item 
DELETE FROM OrderDetails WHERE item_id=4;

-- payment 


INSERT INTO  Payments (payment_id, order_id, user_id, payment_method, amount, status)  
values
(1, 1001, 1, 'Credit Card', 750, 'Completed'),
(2, 1002, 2, 'PayPal', 900, 'Pending'),  
(3, 1003, 3, 'Debit Card', 4750, 'Completed'), 
(4, 1004, 4, 'Bank Transfer', 2550, 'Completed'), 
(5, 1005, 5, 'Cash', 10400, 'Failed'), 
(6, 1006, 6, 'Credit Card', 1050, 'Completed'); 



select * from Payments;

-- Update payment status

update Payments
set status = 'completed'
where payment_id = 5;


 -- Delete a payment record
 DELETE FROM Payments WHERE payment_id=4;



-- Find total revenue for a specific  restaurant 


SELECT Restaurants1.restaurant_name, SUM(Payments.amount) AS total_revenue
FROM Payments 
JOIN Orders ON Payments.order_id = Orders.order_id
JOIN Restaurants1 ON Restaurants1.restaurant_id = Orders.restaurant_id
WHERE Restaurants1.restaurant_id = 103
GROUP BY Restaurants1.restaurant_name;


 -- total revenue by orders
select sum(Payments.amount) as Total_revenue_from_orders
from Payments where status='completed';


INSERT INTO Reviews (Review_id, user_id, restaurant_id, Rating)  
VALUES  
(1, 1, 101, 5),  
(2, 2, 102, 4),  
(3, 3, 103, 5),  
(4, 4, 104, 3),  
(5, 5, 105, 2),  
(6, 6, 106, 4);

-- retreive all revies
select * from Reviews;

-- find avg of all ratings

select avg(Rating)  as Average from Reviews;

-- update the rating
update Reviews 
set rating =4
where Review_id=5;

-- delet a review

delete from Reviews
where Review_id=3;

-- delevery table

INSERT INTO Delivery (delivery_id, order_id, user_id, status, delivery_time, delivery_boy, Delivery_Address)  
VALUES  
(1, 1001, 1, 'Delivered', '12:30:00', 'Ali Raza', 'Ichra, Lahore'),  
(2, 1002, 2, 'Out for Delivery', '13:15:00', 'Ahmed Khan', 'Gulberg, Lahore'),  
(3, 1003, 3, 'Pending', NULL, NULL, 'DHA, Lahore'),  
(4, 1004, 4, 'Delivered', '15:00:00', 'Bilal Hassan', 'Faisal Town, Lahore'),  
(5, 1005, 5, 'Cancelled', NULL, NULL, 'Cantt, Lahore'),  
(6, 1006, 6, 'Out for Delivery', '16:45:00', 'Hassan Malik', 'Model Town, Lahore');  

-- retreive all records 
select * from Delivery;

-- find status by specific order

select order_id,status from Delivery
where order_id = 1003;


-- Update delivery status 
update Delivery 
set Delivery_Address='gawal mandi , lahore'
where delivery_id=3;

-- delete specif recrd

delete from Delivery where delivery_id = 4;

-- now we will create triggers for some necessary tables to ensure data  integrity and security

-- 1 Users1 trigger
DROP TRIGGER new_user_login;
CREATE TRIGGER new_user_login
ON Users1
AFTER INSERT
AS
BEGIN
    INSERT INTO Users1_Backup(user_id, user_name, email, Password, Phone, Date_Time, Type, Address)
    SELECT user_id, username, email, password, phone, GETDATE(), 'Insert', Address
    FROM INSERTED;
END;


INSERT INTO Users1 (user_id, username, email, password, phone, Address) 
VALUES 
(11, 'pasha kamal', 'kamal@123gmail.yahoo.com', 'H123.', '03123456788', 'Androon Lahore');
select* from Users1_Backup;

--------------------------
-- trigger for orders when d`new order is taken by resturant
create trigger new_order
on Orders
after insert 
as
begin
insert into Orders_Backup(order_id,user_id,restaurant_id,order_date,Type)
select order_id,user_id,restaurant_id,getdate(),'INSERT'
from INSERTED;
end;

insert into Orders
values
(1007,7,107,'2025-3-28');
select * from Orders_Backup;

------------------------------------
-- trigger for newly occur transaction
create trigger new_transactions
on Payments
after insert
as
begin
insert into Payments_Backup(payment_id,order_id,user_id,Method,amount,status,Type,Date_Time)
select payment_id,order_id,user_id,payment_method,amount,status,'insert',getdate()
from inserted;
end;
insert into Payments
values
(7,1007,7,'jazzcash',3000,'completed');
select * from Payments_Backup;




-- views

-- all active users who have placed at least one order.

CREATE VIEW Active_users AS
SELECT Users1.username,Users1.user_id,Users1.Address,Orders.order_id
FROM Users1
JOIN Orders
ON Users1.user_id=Orders.user_id;

SELECT * FROM Active_users;


--This view provides a detailed look at menu items along with their restaurant name

CREATE VIEW MenuWithRestaurants AS 
SELECT Restaurants1.restaurant_name,Restaurants1.restaurant_id,MenuItems.item_id,MenuItems.item_name
FROM MenuItems
JOIN Restaurants1
ON Restaurants1.restaurant_id=MenuItems.restaurant_id;

SELECT * FROM MenuWithRestaurants;


--This view shows orders that are not yet delivered.

CREATE VIEW Pending_Orders AS
SELECT Delivery.order_id,Delivery.delivery_id,Delivery.status
FROM Delivery
WHERE Delivery.status='pending';

SELECT * FROM Pending_Orders;

--This view calculates total revenue generated by each restaurant
CREATE VIEW Totalrevenue AS
SELECT Restaurants1.restaurant_name,Orders.order_id,Payments.amount,Payments.payment_id
FROM Payments
JOIN Orders
ON Payments.order_id= Orders.order_id
JOIN Restaurants1
ON Orders.restaurant_id=Restaurants1.restaurant_id
WHERE Payments.status='Completed';

SELECT * FROM Totalrevenue;


--This view displays each customer's order history

CREATE VIEW Customer_Order_History AS 
SELECT Users1.username,Restaurants1.restaurant_name,orders.order_id,Payments.amount
FROM Users1
JOIN Payments
ON Users1.user_id=Payments.user_id
JOIN Orders
ON Payments.order_id=Orders.order_id
JOIN Restaurants1
ON Restaurants1.restaurant_id=Orders.restaurant_id;


SELECT * FROM Customer_Order_History;


--This view filters restaurants with an average of 3 or higher.

CREATE VIEW High_Rated_Restaurants AS 
SELECT Restaurants1.restaurant_name, AVG(Reviews.Rating) AS Average_rating
FROM Reviews
JOIN Restaurants1
ON Reviews.restaurant_id=Restaurants1.restaurant_id
GROUP BY Restaurants1.restaurant_name
HAVING AVG(Reviews.Rating) >= 3;

SELECT * FROM High_Rated_Restaurants;


--This view lists the most ordered food items.

CREATE VIEW MostOrderedItem AS
SELECT TOP 3 MenuItems.item_id, MenuItems.item_name,Orders.order_id,OrderDetails.quantity
FROM MenuItems
JOIN OrderDetails
ON OrderDetails.item_id = MenuItems.item_id
JOIN Orders
ON OrderDetails.order_id = Orders.order_id
ORDER BY OrderDetails.quantity DESC;

SELECT * FROM MostOrderedItem ;


--This view shows all failed payments.

CREATE VIEW Failed_Transactions AS
SELECT Restaurants1.restaurant_name,Orders.order_id,Payments.payment_id,Payments.status
FROM Payments
JOIN Orders
ON Payments.order_id= Orders.order_id
JOIN Restaurants1
ON Orders.restaurant_id=Restaurants1.restaurant_id
WHERE Payments.status='Failed';

SELECT * FROM Failed_Transactions;



--This view provides a quick snapshot of all orders and their current delivery statuses.

CREATE VIEW DeliveryStatus AS 
SELECT Delivery.status , Orders.order_id, Users1.username
FROM Delivery
JOIN Orders
ON Orders.order_id= Delivery.order_id
JOIN Users1
ON Orders.user_id = Users1.user_id;

SELECT * FROM DeliveryStatus;

--"Find all users who haven’t placed any order."
SELECT *
FROM Users1
WHERE user_id NOT IN (
    SELECT DISTINCT user_id
    FROM Orders
);
--List all users who ordered more than once.
SELECT Users1.username, COUNT(Orders.order_id) AS order_count
FROM users1
JOIN Orders ON Users1.user_id = Orders.user_id
GROUP BY Users1.username
HAVING COUNT(Orders.order_id) > 1;




--Find users who ordered from multiple restaurants.

SELECT username
FROM users1
WHERE user_id IN (
    SELECT user_id
    FROM orders
    GROUP BY user_id
    HAVING COUNT(DISTINCT restaurant_id) > 1
);


--Show users who have given a review and completed payment.

SELECT DISTINCT Users1.username
FROM Users1 
JOIN Reviews  ON
Users1.user_id = Reviews.user_id
JOIN Payments
ON Users1.user_id = Payments.user_id 
WHERE Payments.status = 'Completed' AND Payments.payment_id IS NOT NULL;


--Show top 5 biggest payments made
SELECT TOP 5 *
FROM Payments
ORDER BY amount DESC;


--Users with highest spending (total payments sum).

SELECT TOP 1 Users1.username, SUM(Payments.amount) AS total_spent
FROM Users1 
JOIN Payments 
ON Users1.user_id = Payments.user_id
GROUP BY Users1.username;

--Find users who have made payments greater than the average payment amount.

SELECT username
FROM Users1
WHERE user_id IN (
    SELECT user_id
    FROM Payments
    WHERE amount > (SELECT AVG(amount) FROM Payments)
);
--list resaturant with no orders yet
select *
from Restaurants1 where restaurant_id not in 
(select restaurant_id from Orders);

--restaurant with rating 4 or 5 
SELECT DISTINCT Restaurants1.*
FROM Restaurants1 
JOIN Reviews  ON Restaurants1.restaurant_id =Reviews.restaurant_id
WHERE Reviews.Rating IN (4, 5);

--restaurant with most menu item
SELECT top 1 Restaurants1.restaurant_name, COUNT(MenuItems.item_id) AS item_count
FROM Restaurants1 
JOIN MenuItems  ON Restaurants1.restaurant_id = MenuItems.restaurant_id
GROUP BY Restaurants1.restaurant_name
ORDER BY item_count DESC
;
--most recent 5 orders on basis of date
SELECT  top 5 *
FROM Orders
ORDER BY order_date DESC;


--orders with pending deleivery
select Orders.*
from Orders inner join
Delivery on Orders.order_id=Delivery.order_id
where Delivery.Status='Pending';

--total number of orders each day
SELECT order_date, COUNT(*) AS total_orders
FROM Orders
GROUP BY order_date
ORDER BY order_date DESC;


-----------------------------------------NORMALIZATION-----------------------------

CREATE TABLE Users1 (
    user_id INT,
    username VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100),
    phone VARCHAR(15),
    Address VARCHAR(100) -- in this address is multivalued
);

INSERT INTO Users1 (user_id, username, email, password, phone, Address)  
VALUES  
(1, 'Umaid Shahzad', 'umaid@example.com', 'mypassword1', '3001234567', 'Ichra, Lahore'),  
(2, 'Ali Malik', 'ali.malik@example.com', 'securepass2', '3123456789', 'Gulberg, Lahore'),  
(3, 'Syed Hasnain Pasha', 'hasnain.pasha@example.com', 'strongpass3', '3214567890', 'DHA, Lahore'),  
(4, 'Sara Ahmed', 'sara.ahmed@example.com', 'passcode4', '3007654321', 'Faisal Town, Lahore'),  
(5, 'Bilal Hassan', 'bilal.hassan@example.com', 'qwerty5', '3119876543', 'Johar Town, Lahore'),  
(6, 'Hina Malik', 'hina.malik@example.com', '123password6', '3228765432', 'Model Town, Lahore'),  
(7, 'Zain Ul Abideen', 'zain.abideen@example.com', 'mysecurepass7', '3001122334', 'Ichra, Lahore');

-- 1NF
CREATE TABLE Users_1NF (
    user_id INT,
    username VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100),
    phone VARCHAR(15),
    area VARCHAR(100), -- now we have resolved address into area and city to remove multivalues for each row
    city VARCHAR(100)
);

INSERT INTO Users_1NF VALUES  
(1, 'Umaid Shahzad', 'umaid@example.com', 'mypassword1', '3001234567', 'Ichra', 'Lahore'),  
(2, 'Ali Malik', 'ali.malik@example.com', 'securepass2', '3123456789', 'Gulberg', 'Lahore'),  
(3, 'Syed Hasnain Pasha', 'hasnain.pasha@example.com', 'strongpass3', '3214567890', 'DHA', 'Lahore'),  
(4, 'Sara Ahmed', 'sara.ahmed@example.com', 'passcode4', '3007654321', 'Faisal Town', 'Lahore'),  
(5, 'Bilal Hassan', 'bilal.hassan@example.com', 'qwerty5', '3119876543', 'Johar Town', 'Lahore'),  
(6, 'Hina Malik', 'hina.malik@example.com', '123password6', '3228765432', 'Model Town', 'Lahore'),  
(7, 'Zain Ul Abideen', 'zain.abideen@example.com', 'mysecurepass7', '3001122334', 'Ichra', 'Lahore');

-- 2NF
CREATE TABLE Users_2NF (
    user_id INT PRIMARY KEY,
    username VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE Address_2NF ( --in 2nf we make a separate table from previous one with the help of primary key
    address_id INT PRIMARY KEY,
    user_id INT,
    area VARCHAR(100),
    city VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES Users_2NF(user_id)
);

INSERT INTO Users_2NF VALUES  
(1, 'Umaid Shahzad', 'umaid@example.com', 'mypassword1', '3001234567'),  
(2, 'Ali Malik', 'ali.malik@example.com', 'securepass2', '3123456789'),  
(3, 'Syed Hasnain Pasha', 'hasnain.pasha@example.com', 'strongpass3', '3214567890'),  
(4, 'Sara Ahmed', 'sara.ahmed@example.com', 'passcode4', '3007654321'),  
(5, 'Bilal Hassan', 'bilal.hassan@example.com', 'qwerty5', '3119876543'),  
(6, 'Hina Malik', 'hina.malik@example.com', '123password6', '3228765432'),  
(7, 'Zain Ul Abideen', 'zain.abideen@example.com', 'mysecurepass7', '3001122334');

INSERT INTO Address_2NF VALUES  
(1, 1, 'Ichra', 'Lahore'),  
(2, 2, 'Gulberg', 'Lahore'),  
(3, 3, 'DHA', 'Lahore'),  
(4, 4, 'Faisal Town', 'Lahore'),  
(5, 5, 'Johar Town', 'Lahore'),  
(6, 6, 'Model Town', 'Lahore'),  
(7, 7, 'Ichra', 'Lahore');

--3NF
CREATE TABLE Users_3NF (
    user_id INT PRIMARY KEY, --same as in 2nff
    username VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE Cities (
    city_id INT PRIMARY KEY, 
    city_name VARCHAR(100)
);

CREATE TABLE Address_3NF (
    address_id INT PRIMARY KEY,
    user_id INT,
    area VARCHAR(100),
    city_id INT,
    FOREIGN KEY (user_id) REFERENCES Users_3NF(user_id), -- as city is same so it can act likie foreign key
    FOREIGN KEY (city_id) REFERENCES Cities(city_id)
);

INSERT INTO Cities VALUES (1, 'Lahore');

INSERT INTO Users_3NF VALUES  
(1, 'Umaid Shahzad', 'umaid@example.com', 'mypassword1', '3001234567'),  
(2, 'Ali Malik', 'ali.malik@example.com', 'securepass2', '3123456789'),  
(3, 'Syed Hasnain Pasha', 'hasnain.pasha@example.com', 'strongpass3', '3214567890'),  
(4, 'Sara Ahmed', 'sara.ahmed@example.com', 'passcode4', '3007654321'),  
(5, 'Bilal Hassan', 'bilal.hassan@example.com', 'qwerty5', '3119876543'),  
(6, 'Hina Malik', 'hina.malik@example.com', '123password6', '3228765432'),  
(7, 'Zain Ul Abideen', 'zain.abideen@example.com', 'mysecurepass7', '3001122334');

INSERT INTO Address_3NF VALUES  
(1, 1, 'Ichra', 1),  
(2, 2, 'Gulberg', 1),  
(3, 3, 'DHA', 1),  
(4, 4, 'Faisal Town', 1),  
(5, 5, 'Johar Town', 1),  
(6, 6, 'Model Town', 1),  
(7, 7, 'Ichra', 1);






