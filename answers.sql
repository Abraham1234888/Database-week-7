-- product table. a NEW TABLE WAS CREATED TO ACHIEVE 1NF
CREATE TABLE product(
id int primary key auto_increment,
productName varchar(50) not null
);
-- productdetail table
create table productdetail (
id int primary key auto_increment,
OrderID INT NOT NULL,
CustomerName varchar(50) not null,
foreign key(OrderID) REFERENCES product (id)
);

insert into product (productName)
values
('Laptop'),
('Mouse'),
('Tablet'),
('Keyboard'),
('Mouse'),
('Phone');

insert into productdetail (OrderID, CustomerName)
values 
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark'),
(104, 'Jerry Banks'),
(105, 'Tery Kay'),
(106, 'Bio Gates');



-- achieving 2NF CREATING A NEW TABLE
-- customer table
create table customer(
id int primary key auto_increment,
customerName varchar(50) not null,
customerADD varchar(50) NOT NULL
);

CREATE TABLE orderdetails(
id int primary key auto_increment,
orderID INT not null,
product varchar(50)not null,
quantity int not null,
foreign key(orderID) references customer(id)
);

insert into customer(customerName, customerADD)
values
('John Doe', 'Kenya'),
('John Doe', 'Kenya'),
('Jane Smith', 'Kenya'),
('Jane Smith', 'Kenya'),
('Jane Smith', 'Kenya'),
('Emily Clark', 'Kenya');

insert into orderdetails(orderID, product, quantity)
values
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);