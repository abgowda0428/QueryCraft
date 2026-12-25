select
	*
from
	INFORMATION_SCHEMA.TABLES t ;

select
	*
from
	SalesLT.Customer c

SELECT
	*
FROM
	SalesLT.CustomerAddress ca 	

SELECT
	c.FirstName ,
	ca.AddressType
from
	SalesLT.Customer c
inner join SalesLT.CustomerAddress ca 
on
	c.CustomerID = ca.CustomerID
where
	ca.AddressType = 'Shipping';

select
	count(*)
from
	SalesLT.Product p ;

select
	count(*)
from
	SalesLT.ProductCategory pc ;

select
	p.ProductID ,
	p.ListPrice ,
	p.Color
from
	SalesLT.Product p
where
	p.ProductID = 710;

select
	p.ProductID ,
	p.ListPrice ,
	p.Color
from
	SalesLT.Product p
where
	p.ProductID > 710;
-- if we dont use the '=' the 710 wont include in that thing 

select
	p.ProductID ,
	p.ListPrice ,
	p.Color
from
	SalesLT.Product p
where
	p.ProductID <= 710;

select
	p.ProductID ,
	p.ListPrice ,
	p.Color
from
	SalesLT.Product p
where
	p.ProductID <> 710;
-- != in the place of the <> both perform the same operations

select
	p.ProductID as ID
from
	SalesLT.Product p
where
	NOT (p.ProductID = 710);
-- NOT works as flase  , means the p.ProductID is NOT 710.

select
	p.ProductID ,
	p.Color
from
	SalesLT.Product p
where
	p.Color = N'White';
-- N is just define the Type of the data means 'Nvarchar'

select
	p.SellStartDate
from
	SalesLT.Product p
where
	p.SellStartDate > '2006-07-01T00:00:00';
-- standard formate to query the date with time 'T' is the placeholder in between the date and time to seprate the time 

select
	p.ProductID ,
	p.Color ,
	p.Name
from
	SalesLT.Product p
where
	p.Name Like 'HL Road Frame% 5_'
	-- % is for matching the patterns & _ is place holder of combination we get

select
	p.Color
from
	SalesLT.Product p
where
	p.Color like '[^B-M]%';
-- ^ is acts as NOT and [ ] we will use to range '[BM]%' tjhis means 1st letter of B or M .


select
	*
from
	SalesLT.Product p
where
	p.Color = 'White'
	and p.ProductID = 710;

select
	*
from
	SalesLT.Product p
where
	p.Color = 'White'
	or p.ProductID = 710;

select
	p.ProductID,
	p.Color
from
	SalesLT.Product p
WHERE
	p.Color IN ('White', 'Red');
-- list of array for checking for multiple values

select
	p.ProductID
from
	SalesLT.Product p
where
	p.ProductID NOT BETWEEN 710 and 720;
-- get the values between the range ,NOT make it flase 

select
	p.ProductID
from
	SalesLT.Product p
where
	p.Weight is NULL;
-- no value 

select
	p.ProductID ,
	p.Color
from
	SalesLT.Product p
WHERE
	p.Color <> 'White'
	and p.Weight is NOT NULL;
-- statment says that the color should not white and weight should not null
