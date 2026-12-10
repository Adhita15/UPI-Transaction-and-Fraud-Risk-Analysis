Use upi_transactions;
-- What is Failed TRansactions Rate in %
Select concat(round(
	   (Select Count(*) from upi_data where transaction_status="FAILED")*100
           /Count(*),2),"%")as Failed_Transaction_Rate
from upi_data;

-- which device type contribute most to failed transactions
Select device_type, 
        count(*) as Total_Transactions,
        sum(amount_INR) as total_amount_lost 
from upi_data where transaction_status="FAILED" 
group by device_type 
order by sum(amount_INR) desc;

-- which network type contribute most to failed transactions
Select network_type, 
        count(*) as Total_Transactions,
        sum(amount_INR) as total_amount_lost 
from upi_data where transaction_status="FAILED" 
group by network_type 
order by sum(amount_INR) desc;

-- How much total transaction value is lost due to failed transactions
Select sum(amount_INR) as total_amount_lost 
from upi_data where transaction_status="FAILED";

-- Which transaction type experiences the highest failure rate?
Select transaction_type,
	   count(*) as total_transactions,
       concat(round(sum(transaction_status="FAILED")*100/Count(*),2),"%") as Failure_Rate
from upi_data
group by transaction_type
order by Failure_Rate desc;

-- During which sessions do transactions fail most frequently
Select Sessions,
	count(transaction_id) as total_transactions,
    sum(amount_INR) as total_amount_lost
from upi_data where transaction_status="FAILED"
group by Sessions
Order by count(transaction_id) desc;

-- Transaction Failure rates compare between weekdays and weekends
Select is_weekend,
		count(*) as Total_Transactions,
       concat(round(sum(transaction_status="FAILED")*100/count(*),2),"%") as Failure_Rate
from upi_data
group by is_weekend
order by Failure_Rate desc;

-- Which merchant categories experience the highest number and value of failed transactions
Select merchant_category,
      count(*) as Total_Transactions,
      sum(amount_INR) as total_amount_lost
from upi_data where transaction_status="FAILED"
group by merchant_category
order by sum(amount_INR) desc;

-- Which states record the highest number of failed transactions?
Select sender_state,
       count(*) as Total_Transactions
from upi_data where transaction_status="FAILED"
group by sender_state
order by count(*) desc;

-- What percentage of total transactions are flagged as fraudulent?
Select 
       concat(round(
			  (Select count(*) from upi_data where fraud_flag="Fraudulent")*100/count(*),2),"%") as Fraudulent_Rate
from upi_data;

-- Which sender bank has the highest rate of fraud flags
Select sender_bank,
       concat(round(sum(fraud_flag="Fraudulent")*100/count(*),2),"%") as Fraud_Rate
from upi_data
group by sender_bank
order by Fraud_rate desc;

-- What is the total transaction amount flagged as fraudulent
Select sum(amount_INR) as total_transaction_amount 
from upi_data where fraud_flag="Fraudulent";

-- Which states and sessions have the highest fraud exposure value
Select sender_state,
       Sessions,
       concat(round(sum(amount_INR)/1000,2),"K") as Exposure_Value
from upi_data where fraud_flag="Fraudulent"
group by sender_state,Sessions
order by sum(amount_INR) desc;

-- Which merchant categories experience the highest number of fraudulent transactions and fraud exposure
Select merchant_category,
       count(*) as total_transactions,
       sum(amount_INR) as total_exposure
from upi_data where fraud_flag="Fraudulent"
group by merchant_category
order by sum(amount_INR) desc;

-- Which transaction types record the highest number of fraudulent transactions and exposure
Select transaction_type,
	   count(*) as total_Transactions,
       sum(amount_INR) as total_exposure
from upi_data where fraud_flag="Fraudulent"
group by transaction_type
order by count(*) desc;





