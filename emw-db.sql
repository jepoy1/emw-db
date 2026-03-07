-- Products
CREATE TABLE products (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    description VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- Purchase order headers
CREATE TABLE purchase_orders (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    po_number       VARCHAR(50) NOT NULL UNIQUE,
    order_date      DATE NOT NULL,
    company         VARCHAR(255) NOT NULL,
    delivery_status ENUM('NOT STARTED','IN-PROGRESS','COMPLETED')
                    NOT NULL DEFAULT 'NOT STARTED',
    payment_status  ENUM('NO PAYMENTS','PARTIALLY PAID','FULLY PAID')
                    NOT NULL DEFAULT 'NO PAYMENTS'
) ENGINE=InnoDB;

-- Purchase order line items (each PO has many products)
CREATE TABLE purchase_order_items (
    id                 INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    purchase_order_id  INT UNSIGNED NOT NULL,
    product_id         INT UNSIGNED NOT NULL,
    quantity           INT UNSIGNED NOT NULL,
    unit_price         DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_poi_po
        FOREIGN KEY (purchase_order_id)
        REFERENCES purchase_orders(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_poi_product
        FOREIGN KEY (product_id)
        REFERENCES products(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Sales invoice headers
CREATE TABLE sales_invoices (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    invoice_number  VARCHAR(50) NOT NULL UNIQUE,
    invoice_date    DATE NOT NULL,
    purchase_order_id INT UNSIGNED NOT NULL,
    company         VARCHAR(255) NOT NULL,
    payment_status  ENUM('NO PAYMENTS','PARTIALLY PAID','FULLY PAID')
                    NOT NULL DEFAULT 'NO PAYMENTS'
,
    CONSTRAINT fk_invoice_po
        FOREIGN KEY (purchase_order_id)
        REFERENCES purchase_orders(id)
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Sales invoice line items (each invoice has many products)
CREATE TABLE sales_invoice_items (
    id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    sales_invoice_id  INT UNSIGNED NOT NULL,
    product_id        INT UNSIGNED NOT NULL,
    quantity          INT UNSIGNED NOT NULL,
    unit_price        DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_sii_invoice
        FOREIGN KEY (sales_invoice_id)
        REFERENCES sales_invoices(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_sii_product
        FOREIGN KEY (product_id)
        REFERENCES products(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Delivery receipt headers
CREATE TABLE delivery_receipts (
    delivery_receipt_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_date          DATE NOT NULL,
    purchase_order_id   INT UNSIGNED NOT NULL,
    company             VARCHAR(255) NOT NULL
,
    CONSTRAINT fk_receipt_po
        FOREIGN KEY (purchase_order_id)
        REFERENCES purchase_orders(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Delivery receipt line items (each receipt has many products)
CREATE TABLE delivery_receipt_items (
    id                  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    delivery_receipt_id INT UNSIGNED NOT NULL,
    product_id          INT UNSIGNED NOT NULL,
    quantity            INT UNSIGNED NOT NULL,

    CONSTRAINT fk_dri_receipt
        FOREIGN KEY (delivery_receipt_id)
        REFERENCES delivery_receipts(delivery_receipt_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_dri_product
        FOREIGN KEY (product_id)
        REFERENCES products(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;