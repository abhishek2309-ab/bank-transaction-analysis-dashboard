select* from bank_transactions_data_2_augmented_clean_2;
select count(*) As total_customers from bank_transactions_data_2_augmented_clean_2;
select avg(AccountBalance) As Avg_Balance from bank_transactions_data_2_augmented_clean_2;
select AccountID, AccountBalance from bank_transactions_data_2_augmented_clean_2 
order by AccountBalance desc limit 5;
select TransactionType, count(*) As TransactionAmount from bank_transactions_data_2_augmented_clean_2 
group by TransactionType;
select AccountId, AccountBalance from  bank_transactions_data_2_augmented_clean_2 where AccountBalance >
( select Avg(AccountBalance) from bank_transactions_data_2_augmented_clean_2 );
select AccountID, AccountBalance, RANK() over (order by AccountBalance Desc) As rank_number from
bank_transactions_data_2_augmented_clean_2 ;
