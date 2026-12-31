SELECT customer_id, COUNT(visit_id)
FROM Visists AS V
LEFT JOIN Transactions AS T
ON V.visit_id = T.visit_id
WHERE T.visit_id IS NULL
GROUP BY T.customer_id