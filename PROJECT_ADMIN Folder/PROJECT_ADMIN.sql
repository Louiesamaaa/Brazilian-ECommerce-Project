CREATE TABLE customers (
    customer_id                 VARCHAR2(50)     PRIMARY KEY,
    customer_unique_id          VARCHAR2(50)     NOT NULL,
    customer_zip_code_prefix    VARCHAR2(10),
    customer_city               VARCHAR2(100),
    customer_state              VARCHAR2(5)
);


CREATE TABLE geolocation (
    geolocation_zip_code_prefix     VARCHAR2(10)     PRIMARY KEY,
    geolocation_lat                 VARCHAR2(50),
    geolocation_lng                 VARCHAR2(50),
    geolocation_city                VARCHAR2(100),
    geolocation_state               VARCHAR2(5)
);

CREATE TABLE order_items (
    order_id                    VARCHAR2(50),
    order_item_id               NUMBER,
    product_id                  VARCHAR2(50),
    seller_id                   VARCHAR2(50),
    shipping_limit_date         TIMESTAMP,
    price                       NUMBER(10,2),
    freight_value               NUMBER(10,2)
);

CREATE TABLE order_payments(
    order_id                    VARCHAR2(50),
    payment_sequential          NUMBER,
    payment_type                VARCHAR2(50),
    payment_installments        NUMBER,
    payment_value               NUMBER(10,2)
);

CREATE TABLE order_reviews (
    review_id                   VARCHAR2(50),
    order_id                    VARCHAR2(50),
    review_score                NUMBER,
    review_comment_title        VARCHAR2(100),
    review_comment_message      VARCHAR2(4000),
    review_creation_date        TIMESTAMP,
    review_answer_timestamp     TIMESTAMP
);

CREATE TABLE orders (
    order_id                        VARCHAR2(50)     PRIMARY KEY,
    customer_id                     VARCHAR2(50),
    order_status                    VARCHAR2(20),
    order_purchase_timestamp        TIMESTAMP,
    order_approved_at               TIMESTAMP,
    order_delivered_carrier_date    TIMESTAMP,
    order_delivered_customer_date   TIMESTAMP,
    order_estimated_delivery_date   TIMESTAMP
);

CREATE TABLE products (
    product_id                      VARCHAR2(50)     PRIMARY KEY,
    product_category_name           VARCHAR2(100),
    product_name_lenght             NUMBER,
    product_description_lenght      NUMBER,
    product_photos_qty              NUMBER,
    product_weight_g                NUMBER,
    product_length_cm               NUMBER,
    product_height_cm               NUMBER,
    product_width_cm                NUMBER
);

CREATE TABLE sellers (
    seller_id                       VARCHAR2(50)     PRIMARY KEY,
    seller_zip_code_prefix          VARCHAR2(10),
    seller_city                     VARCHAR2(100),
    seller_state                    VARCHAR2(5)
);

CREATE TABLE product_category_name_translation (
    product_category_name           VARCHAR2(100)    PRIMARY KEY,
    product_category_name_english   VARCHAR2(200)
);


DROP TABLE geolocation;

CREATE TABLE geolocation (
    geolocation_zip_code_prefix     VARCHAR2(10),
    geolocation_lat                 VARCHAR2(50),
    geolocation_lng                 VARCHAR2(50),
    geolocation_city                VARCHAR2(100),
    geolocation_state               VARCHAR2(5)
);