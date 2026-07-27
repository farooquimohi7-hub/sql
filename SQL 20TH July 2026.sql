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
EndDate date, accountid int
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

show tables;
desc customers;
desc accounts;
desc branches;

insert into branches(BranchID, BranchName, BranchAddress, BranchPhone) values
(1, "BankOfIndia", "Baroda",7715809765);

insert into branches(BranchID, BranchName, BranchAddress, BranchPhone) values
(2, "BankOfBaroda", "Vashi",9821322697);

insert into branches(BranchID, BranchName, BranchAddress, BranchPhone) values
(3, "BankOfMaharashtra", "Mazgaon",7715809768);

insert into branches(BranchID, BranchName, BranchAddress, BranchPhone) values
(4, "Kotak", "Bandra",7715809761);

insert into branches(BranchID, BranchName, BranchAddress, BranchPhone) values
(5, "HDFC", "Dadar",7715809763);

select * from branches;

select distinct(BranchName) from branches;



update branches set branchphone = 9967057375 where branchid=3;

insert into branches(BranchID, BranchName, BranchAddress, BranchPhone) values
(6, "IndusInd", "Khar",9821591177);

desc loans;
select * from accounts;
insert into loans(LoanID, LoanAmount, InterestRate, StartDate, EndDate, accountid) values
(1, 10000, 5,'2026-05-01', '2027-05-01', 101);

insert into loans(LoanID, LoanAmount, InterestRate, StartDate, EndDate, accountid) values
(2, 20000, 6,'2026-06-01', '2027-06-01', 102);

insert into loans(LoanID, LoanAmount, InterestRate, StartDate, EndDate, accountid) values
(3, 30000, 7,'2026-07-01', '2027-07-01', 103);

insert into loans(LoanID, LoanAmount, InterestRate, StartDate, EndDate, accountid) values
(4, 40000, 8,'2026-08-01', '2027-08-01', 104);

insert into loans(LoanID, LoanAmount, InterestRate, StartDate, EndDate, accountid) values
(5, 50000, 10,'2026-09-01', '2027-09-01', 105);

select * from loans;
drop table loans;

select * from accounts;
#to find the unique accounttype
select distinct(AccountType) from accounts;
#groupby
select min(balance), AccountType from accounts group by AccountType;
select max(balance), AccountType from accounts group by AccountType;
select count(balance), AccountType from accounts group by AccountType;
select sum(balance), AccountType from accounts group by AccountType;
select avg(balance), AccountType from accounts group by AccountType;

select distinct(BranchName) from branches;
select distinct(BranchAddress) from branches;
#null handling
select * from customers;

update customers set email = " " where customerid=4;

update customers set email = null where customerid=4;

select * from customers where email is null;

update customers set lastname = null where customerid=1;

select * from customers where lastname is null;

select * from customers where email is not null;

select * from customers where lastname is not null;

desc transactions;

insert into transactions(TransactionID, TransactionDate, Amount, TransactionType) values
(1, '2026-09-01', 250000,"Cash");

select * from transactions;

insert into transactions(TransactionID, TransactionDate, Amount, TransactionType) values
(2, '2026-01-01', 30000,"Card");

insert into transactions(TransactionID, TransactionDate, Amount, TransactionType) values
(3, '2026-02-01', 35000,"UPI");

insert into transactions(TransactionID, TransactionDate, Amount, TransactionType) values
(4, '2026-03-01', 40000,"Cash");

insert into transactions(TransactionID, TransactionDate, Amount, TransactionType) values
(5, '2026-04-01', 45000,"Card");

insert into transactions(TransactionID, TransactionDate, Amount, TransactionType) values
(6, '2026-05-01', 50000,"UPI");

select * from transactions;

select * from loans;

select * from loans where StartDate>"2026-07-01";

delete from loans where LoanId=5;

insert into loans(LoanID, LoanAmount, InterestRate, StartDate, EndDate) values
(5, 50000, 10,'2026-09-01', '2027-09-01');

select max(InterestRate) from loans;

select * from loans order by interestrate desc limit 1;
select interestrate from loans order by interestrate desc limit 1;

select interestrate from loans order by interestrate desc limit 1 offset 1;
#Cases
select * from accounts;
select AccountId, AccountType, Balance,
case
when Balance>40000 then "Rich"
when Balance>30000 then "Stable"
when Balance>20000 then "AVG"
else "Work Hard"
end
as accounttype from accounts;

select * from accountbranches;
select * from accounts;
select * from branches;
select * from customers;
select * from dr332;
select * from loans;
select * from transactions;

select AccountID, Balance, rank() over (order by Balance desc) from accounts; #rank formula
update accounts set balance=40000 where accountid=103;

select LoanID, LoanAmount, rank() over (order by LoanAmount desc) from loans;
update loans set LoanAmount=50000 where LoanID=4;

select LoanID, LoanAmount, dense_rank() over (order by LoanAmount desc) from loans; #dense rank

select AccountID, Balance, dense_rank() over (order by Balance desc) from accounts;

select TransactionID, Amount, rank() over (order by Amount desc) from transactions;

select AccountID, Balance, AccountType, rank() over (partition by AccountType order by Balance desc) as typewise_ranking from accounts;
update accounts set balance=30000 where accountid=102;

select * from accounts;

update accounts set balance=50000 where accountid=103;

select AccountID, Balance, AccountType, percent_rank() over (partition by AccountType order by Balance desc) as typewise_ranking from accounts; #percent rank #partition by

select AccountID, Balance, lead(Balance) over (order by Balance desc) as lead_balance from accounts; #lead

select AccountID, Balance, lag(Balance) over (order by Balance desc) as lead_balance from accounts; #lag

select AccountID, AccountType, Balance from accounts where AccountType= "Savings" or AccountType="Salary";
#Membership
select AccountID, AccountType, Balance from accounts where AccountType in ("Savings", "Salary");

select LoanID, LoanAmount, InterestRate, rank() over (partition by InterestRate order by LoanAmount desc) as loanwise_ranking from loans;

select LoanID, LoanAmount, InterestRate, dense_rank() over (partition by InterestRate order by LoanAmount desc) as loanwise_ranking from loans;

select LoanID, LoanAmount, InterestRate, percent_rank() over (partition by InterestRate order by LoanAmount desc) as loanwise_ranking from loans;

select LoanID, LoanAmount, lead(LoanAmount) over (order by LoanAmount desc) as lead_LoanAmount from loans; #lead

update loans set LoanAmount=50000 where LoanID=4;

select * from loans;

select LoanID, LoanAmount, lag(LoanAmount) over (order by LoanAmount desc) as lead_LoanAmount from loans; #lead

select LoanID, LoanAmount, dense_rank() over (order by LoanAmount desc) from loans; #dense rank

select LoanID, LoanAmount, rank() over (order by LoanAmount desc) from loans; #rank

select LoanID, LoanAmount, percent_rank() over (order by LoanAmount desc) from loans; #percent rank
#having clause
select min(Balance), AccountType from accounts group by AccountType;

select min(Balance), AccountType from accounts group by AccountType order by min(Balance);

select min(Balance), AccountType from accounts group by AccountType having (min(Balance)>100000) order by min(Balance);

update accounts set Balance=100000 where AccountID=105;
update accounts set Balance=200000 where AccountID=104;
update accounts set Balance=300000 where AccountID=103;
update accounts set Balance=400000 where AccountID=102;
update accounts set Balance=500000 where AccountID=101;

select * from accounts;
select * from transactions;

select min(Amount), TransactionType from transactions group by TransactionType having (min(Amount)>20000) order by min(Amount);

select now();
select current_date();
select current_time();
select current_timestamp();
select current_user();

select * from customers;

select year(accountcreation_date) as year_of_creation from customers;
select month(accountcreation_date) as month_of_creation from customers;
select day(accountcreation_date) as day_of_creation from customers;
select hour(now()), minute(now()), second(now());

select datediff(now(), accountcreation_date) as total_days from customers;

select datediff(now(), accountcreation_date) as total_days from customers order by total_days limit 1;

select * from loans;
select datediff(EndDate, StartDate) as duration_loan from loans;
select date_add(now(), interval 6 day);
select date_add(now(), interval 6 month);
select date_add(now(), interval 6 year);

select customerid, date_add(accountcreation_date, interval 6 month) as lockinperiod from customers;

select greatest("2027-05-01", "2027-09-01", "2026-08-01") as the_greatest_value from loans;
select * from accounts;
select greatest(450,345,274,567) from accounts limit 1;
select least(450,345,274,567) from accounts limit 1;
#string fucntion
select upper(firstname), lower(lastname), lower (concat(firstname," ", lastname)) as full_name from customers;

select length(firstname), (lastname) from customers;

select left(firstname, 2), right(firstname, 2) from customers;
#MathFunction
select round(270.64, 0), floor(234.51), ceil(252.25);
select 3+5, 3-5, 3*2, 3/3, 6%4;
select truncate(222.253,0);
select abs(-235), abs(235);
select mod(24,7), 24%7;
select power(2,8);
select sign(250);
select exp(1);

select * from customers;
select * from accounts;

#Joins

select c.customerid, c.firstname, a.balance, a.accountid from customers c
inner join accounts a
on c.customerid=a.customerid;

select * from loans;
select * from accounts;
set sql_safe_updates=0;

select l.AccountID, l.LoanAmount, a.accountType, a.Balance from loans l
inner join accounts a
on l.AccountID=a.accountid;