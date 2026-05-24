create database "decodelab project 3" 
use [decodelab project 3] 

/*View dataset*/
select * from SalesData

/*Fill Blanks In Coupon Code*/
update SalesData set CouponCode = 'No Coupon' where CouponCode is null or CouponCode = ' ' 

/*Most Used Coupon*/
select couponcode, count(*) as usagecount from SalesData group by CouponCode

/*Sales by payment method*/
select paymentmethod, sum(totalprice) as [Total Sales] from SalesData group by paymentmethod

/*Average sales by product*/
select product, AVG(totalprice) as [Avg Sales] from SalesData group by Product

/*Total Orders by referral source*/
select ReferralSource, count(OrderID) as [Total Orders] from SalesData group by ReferralSource