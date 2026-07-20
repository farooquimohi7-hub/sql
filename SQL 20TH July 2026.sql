use bankingdb;
CREATE TABLE Customers(
Customerid int primary key,
FirstName VARCHAR(50),
LastName VARCHAR(50),
Email VARCHAR(100),
Phone VARCHAR(50),
accountcreation_date date
);
DROP table customers;

CREATE TABLE Accounts (
AccountID INT,
AccountType varchar(20),
Balance decimal(10,2)
);

create table Transactions (
TransactionID INT,
TransactionDate date,
Amount Decimal(10,2),
TransactionType varchar(20)
);

create table Branches (
BranchID int,
BranchName varchar(100),
BranchAddress varchar(300),
BranchPhone varchar(15)
);

create table AccountBranches (
AssignmentDate date
);

create table Loans (
LoanId int,
LoanAmount decimal(10,2),
InterestRate decimal(10,2),
StartDate date,
EndDate date
);

ALTER TABLE customers
ADD DateOfBirth date;
ALTER TABLE customers
DROP lastname;
ALTER TABLE customers
MODIFY Phone varchar(50);
ALTER table customers DROP DateOfBirth;

ALTER TABLE Accounts Add Primary Key (AccountID);

insert into customers(customerid, firstname, lastname, email, phone, accountcreation_date) values
(1, "Sumit", "Khiare", "sumit@123", 9821322697, '2026-07-03');

 insert into customers(customerid, firstname, lastname, email, phone, accountcreation_date) values
(2, "Praveen", "Boddupally", "praveen@123", 9821322698, '2026-07-02');

insert into customers(customerid, firstname, lastname, email, phone, accountcreation_date) values
(3, "Daya", "Mestry", "daya@123", 9821322699, '2026-07-01');

insert into customers(customerid, firstname, lastname, email, phone, accountcreation_date) values
(4, "Rushi", "Injale", "rushi@123", 9821322999, '2026-07-04');

insert into customers(customerid, firstname, lastname, email, phone, accountcreation_date) values
(5, "Mohi", "Farooqui", "mohi@123", 9821322888, '2026-07-05');
#update

set sql_safe_updates=0;
#delete

#update

update customers set phone = 7715809766 where customerid=1;

update customers set email = "yaara@123" where customerid=3;

select * from customers;

start transaction;
delete from customers where firstname = "Sumit";

select * from customers;
rollback;

insert into customers(customerid, firstname, lastname, email, phone, accountcreation_date) values
(4, "Rushi", "Injale", "rushi@123", 9821322999, '2026-07-04');

update customers set email = "monuyaara@10" where customerid=5;

start transaction;
delete from customers;
rollback;
#DQL
select * from customers where firstname="Daya";

select email, phone from customers where customerid=3;

update customers set email = "dayasagar@1" where customerid=3;

select * from customers where firstname like "%i"; #endswith

select * from customers where firstname like "m%"; #startswith

select * from customers;

select * from customers where firstname like "%m%"; #starts/ends?with

select * from customers order by firstname asc; #ascending order

select * from customers order by firstname desc; #desceding order

select * from customers order by accountcreation_date;

select * from customers order by accountcreation_date desc;

select * from customers order by accountcreation_date asc;

select * from customers order by accountcreation_date desc limit 1; #latest customer

select * from customers order by accountcreation_date limit 3;

select * from customers order by accountcreation_date desc limit 1 offset 1; #second latest customer , ignore first record

select * from accounts;
insert into accounts(AccountID, AccountType, Balance, customerid) values
(101, "Salary", 50000,1);

alter table accounts add column customerid int;

insert into accounts(AccountID, AccountType, Balance, customerid) values
(102, "Savings", 40000,2);

insert into accounts(AccountID, AccountType, Balance, customerid) values
(103, "Salary", 30000,3);

update accounts set customerid=2 where accountid=102;

insert into accounts(AccountID, AccountType, Balance, customerid) values
(104, "Savings", 20000,4);

insert into accounts(AccountID, AccountType, Balance, customerid) values
(105, "Salary", 10000,5);

select * from accounts;

select * from accounts where balance > 20000;

select * from accounts where Balance > 20000 and AccountType = "Savings";

select * from accounts where balance > 20000 or AccountType = "Salary";

select * from accounts where balance between 40000 and 50000;