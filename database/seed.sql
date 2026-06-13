INSERT INTO users
(full_name,email)
VALUES
('Yash Gupta','yash@gmail.com');


INSERT INTO transactions
(user_id,ticker,transaction_type,quantity,price_per_share,transaction_date)
VALUES

(1,'RELIANCE','BUY',100,980,'2010-06-15'),

(1,'RELIANCE','BUY',50,1450,'2015-04-10'),

(1,'RELIANCE','SELL',40,2100,'2020-09-15'),

(1,'TCS','BUY',80,1200,'2011-08-01'),

(1,'TCS','BUY',50,2200,'2018-03-12'),

(1,'TCS','SELL',30,3100,'2021-05-20'),

(1,'INFY','BUY',150,450,'2012-11-14'),

(1,'INFY','BUY',100,720,'2016-07-25'),

(1,'INFY','SELL',50,1400,'2021-01-18'),

(1,'HDFCBANK','BUY',70,850,'2014-03-15'),

(1,'ICICIBANK','BUY',120,320,'2013-06-10');