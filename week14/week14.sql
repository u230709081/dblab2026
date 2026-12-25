-- INSERT

-- Q1. Insert a new category called 'Electronics'.

insert into Categories(CategoryName, Description) 
values ("Electronics" , "Electronics Devices") ;
select * from Categories;



-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

insert into  Suppliers (SupplierID,  SupplierName , ContactName, Address, City , PostalCode , Country, Phone)
values(31, 'Tech Supplies', "null" , "null" , "null" , "null", "Germany" , "null");
select * from Suppliers where SupplierID = 31;



-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

insert into Orders(OrderID, CustomerID, EmployeeID, OrderDate, ShipperID)
VALUES (10445 ,
		SELECT CustomerID FROM Customers where CustomerName = 'Alfreds Futterkiste' ,
        1, Curdate() , 3);
        
select * from Orders where OrderID = 10445;



-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
UPDATE Customers 
set Country  = 'Sweden' , City = 'Stockholms'
where CustomerName = 'Around The Horn ' and CustomerID = 4;
SELECT CustomerID , CustomerName, City, Country, 
from Customers where CustomerID = 4 ;  



-- Q5. Increase the price of all products in the Dairy Products category by 100%.
update Products 
set Price = Price * 2
where CategoryID = 
	(SELECT CategoryID  FROM Categories
	where CategoryName = 'Dairy Products');
    
select ProductID , ProductName, Price from Products where CategoryID = 4;



-- DELETE

-- Q6. Delete the category 'Electronics'.
 set sql_safe_updates = 0;
 DELETE FROM Categories 
 where CategoryName = 'Electronics ';
 


-- Q7. Delete orders for CustomerID = 69.
,select CustomerID , CustomerName, City, Country
from Customers 
where CustomerID = 69;

SELECT o.OrderID , o.OrderDate , count(od.OrderDetailID ) AS DetailRows
from Orders o
join OrderDetails od ON od.OrderID = o.OrderID 
WHERE o.CustomerID =69
GROUP BY o.OrderID , o.OrderDate ;

delete od From OrderDetails od
join Orders o on od.OrderID = o.OrderID 
WHERE o.CustomerID =69;

DELETE FROM Orders where CustomerID = 69;
DELETE FROM Customers where CustomerID = 69;

