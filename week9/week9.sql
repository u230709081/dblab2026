use company;
DELIMITER $$
CREATE PROCEDURE SelectCustomerByCountry(IN c VARCHAR(45))
BEGIN 
	SELECT * FROM Customers
	WHERE Country = c;
 END $$ 
 DELIMITER ;
 
 SET @country = "Spain" ;
 SELECT @country ;
 CALL SelectCustomerByCountry(@country);
 SELECT @country;
 
 DELIMITER $$
 CREATE PROCEDURE GetOrderCountryByShipper(IN shipper VARCHAR(45) , OUT count INT)
 BEGIN 
	SELECT COUNT(OrderID) INTO count
    FROM Orders
    JOIN Shippers ON Orders.ShipperID = Shippers.ShippersID 
    WHERE ShipperName = shipper;
END $$
DELIMITER ;


select ShipperName from Shippers;
SET @order_cnt = "0";
SELECT @order_cnt;
CALL GetOrderCountryByShipper("United Package" , @order_cnt);
SELECT @order_cnt

DELIMITER $$
CREATE PROCEDURE GetCustomerSalesOut(
	IN inCustomerID INT,
    OUT outName VARCHAR(255),
    OUT outSales FLOAT)
    
BEGIN 
	SELECT CustomerName INTO outName
	FROM Customers
    WHERE CustomerID = inCustomerID;
    
    SELECT IFNULL(SUM(p.Price * od.Quantity),0) INTO outSales
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON p.ProductID = od.ProductID
    WHERE o.CustomerID = inCustomerID;
END $$

DELIMITER;

CALL GetCustomerSalesOut(5 , @name, @sales) select @name , @sales;
CALL GetCustomerSalesOut(2 , @name, @sales) select @name , @sales;



    



    