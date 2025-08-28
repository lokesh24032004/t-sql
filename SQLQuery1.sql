CREATE TABLE
pizza_sales(
sale_id int identity(1,1) primary key,
sale_date DATE, 
pizza_type VARCHAR(50), 
size VARCHAR(20), 
quantity INT, price 
DECIMAL(10, 2), location 
VARCHAR(50) ); 
INSERT INTO pizza_sales (sale_date, pizza_type, size, quantity, price, location) 
VALUES 
('2024-01-01', 'Pepperoni', 'Small', 5, 8.99, 'New York'), 
('2024-01-01', 'Pepperoni', 'Medium', 3, 12.99, 'New York'), 
('2024-01-02', 'Margherita', 'Large', 2, 15.99, 'New York'), 
('2024-01-02', 'BBQ Chicken', 'Small', 4, 9.99, 'Chicago'), 
('2024-01-03', 'Vegetarian', 'Large', 6, 14.99, 'Los Angeles'), 
('2024-01-04', 'Pepperoni', 'Small', 7, 8.99, 'Chicago'), 
('2024-01-05', 'BBQ Chicken', 'Medium', 2, 13.99, 'Los Angeles'), 
('2024-01-06', 'Margherita', 'Small', 8, 7.99, 'New York'), 
('2024-01-07', 'Vegetarian', 'Medium', 3, 12.99, 'Chicago'), 
('2024-01-08', 'Pepperoni', 'Large', 1, 15.99, 'Los Angeles'), 
('2024-01-09', 'BBQ Chicken', 'Large', 2, 17.99, 'New York'), 
('2024-01-10', 'Vegetarian', 'Small', 5, 9.99, 'Chicago');

select * from pizza_sales;