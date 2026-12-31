SELECT P.product_id, ROUND(SUM(T.price * US.units) / SUM(US.units), 2) AS average_price
FROM Prices P
LEFT JOIN UnitsSold US
ON P.product_id = US.product_id AND US.purchase_date BETWEEN P.start_date AND US.end_date
GROUP BY P.product_id