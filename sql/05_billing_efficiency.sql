-- Billing Efficiency

-- pending payment
select 
p.patient_id,
p.first_name,
p.last_name,
sum(b.amount) as total_pending_amount,
count(b.bill_id) as pending_bill_counts
FROM patients p 
JOIN billing b ON p.patient_id = b.patient_id
WHERE b.payment_status = 'Pending'
GROUP BY p.patient_id, p.first_name, p.last_name
ORDER BY total_pending_amount DESC;

-- payment method
 
 select payment_method,
 count(bill_id) as total_bills,
 sum(amount) as total_revenue,
 avg(amount) as avg_bill_amount
 from billing
 group by payment_method
 order by total_revenue desc;
 
 -- High unpaid bills
 
 select 
 bill_id,
 bill_date,
 sum(amount) as total_revenue
 from billing
 where payment_status in ("Pedning", "Failed")
 group by bill_id, bill_date
 order by total_revenue desc;
 
 
