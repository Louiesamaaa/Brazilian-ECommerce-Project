-- Summarized Views of Features
CREATE OR REPLACE VIEW Churn_features_view AS
SELECT
    C.customer_unique_id AS Customer_ID,
    COUNT(DISTINCT(O.Order_ID)) AS Number_of_Orders,
    MAX(O.order_purchase_timestamp) AS Last_Purchase,
    SUM(OP.payment_value) AS Total_Spent,
    AVG(ORR.review_score) AS Average_Review
FROM    customers C
JOIN    orders O
    ON C.customer_id = O.customer_id
LEFT JOIN order_reviews ORR
    ON O.order_id = ORR.order_id
LEFT JOIN order_payments OP
    ON O.order_id = OP.order_id
GROUP BY
    C.customer_unique_id
;

SELECT * FROM Churn_features_view;

-- Create a view that deliver how each product performs based of their total value spent, average reviews
CREATE OR REPLACE VIEW Churn_Products_view AS
SELECT
    P.product_id as ProductID,
    COUNT(DISTINCT(T.Order_ID)) AS OrdersPlaced,
    SUM(T.price) AS Total_Value,
    ROUND(AVG(R.review_score),2) AS Average_Review
FROM    products P
JOIN    order_items T
    ON  P.product_ID = T.product_id
LEFT JOIN order_reviews R
    ON T.order_id = R.order_id
GROUP BY
    P.product_id
;


SELECT * FROM Churn_Products_view;

-- Create a view of which seller perform better
CREATE OR REPLACE VIEW Sellers_Performance AS
SELECT
    S.seller_id as SellerID,
    COUNT(DISTINCT(I.Order_ID)) AS OrdersPlaced,
    SUM(I.price) AS Total_Value,
    ROUND(AVG(R.review_score),2) AS Average_Review
FROM sellers S
JOIN order_items I
    ON S.seller_id = I.seller_id
LEFT JOIN order_reviews R
    ON I.order_id = R.order_id
GROUP BY 
    S.seller_id
ORDER BY 
    Total_Value DESC
;