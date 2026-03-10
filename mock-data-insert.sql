-- PRODUCTS
INSERT INTO products (name, description) VALUES
    ('Stainless Hinge with Handle', ''),
    ('Stainless Hinge without Handle', ''),
    ('Dropside Hinge (All Galvanized)', ''),
    ('Dropside Lock Catcher Front (Dutro 302/422)', ''),
    ('Stainless Seat Shoe Partition', ''),
    ('Dropside Hinge Galvanized (FG8J) (4.5x100x145)', '(4.5x100x145)'),
    ('Forged Lock T-Key', ''),
    ('Windshield Center Post Plate', ''),
    ('Stainless Forged Lock Cover with Oval Center', ''),
    ('Baggage Forged Lock LH/RH', ''),
    ('T Battery Key', ''),
    ('Plate Crank Handle (1x2x85)', ''),
    ('Tension Rod with NLW (16mm x 742) (Dutro WU422)', ''),
    ('Barrel Bolt LBC', ''),
    ('Gas Tank Cover - Medium', '');

-- PURCHASE ORDERS
INSERT INTO purchase_orders (po_number, order_date, company) VALUES
  ('7437', '2026-01-05', 'Hino Motors Philippines'),
  ('7272', '2025-12-10', 'Hino Motors Philippines'),
  ('103922', '2026-02-12', 'Centro Manufacturing Corporation');

-- PURCHASE ORDER ITEMS
-- Assume product IDs start at 1 in the order inserted above.
INSERT INTO purchase_order_items (purchase_order_id, product_id, quantity, unit_price) VALUES
  -- 7437
  (1, 1, 5, 1999.99),
  (1, 2, 10, 29.99),
  (1, 3, 8, 89.99),

  -- 7272
  (2, 4, 6, 349.99),
  (2, 5, 6, 129.99),

  -- 103922
  (3, 1, 3, 1899.99),
  (3, 4, 3, 329.99);

-- SALES INVOICES
INSERT INTO sales_invoices (invoice_number, invoice_date, purchase_order_id, company) VALUES
  ('INV-2001', '2026-03-03', 1, 'Acme Corp'),
  ('INV-2002', '2026-03-04', 2, 'Globex Inc');

-- SALES INVOICE ITEMS
-- Assume invoice IDs start at 1 in the order inserted above.
INSERT INTO sales_invoice_items (sales_invoice_id, product_id, quantity, unit_price) VALUES
  -- INV-2001 for PO-1001
  (1, 1, 3, 1999.99),   -- 3 Laptops
  (1, 2, 10, 29.99),    -- 10 Mice

  -- INV-2002 for PO-1002
  (2, 4, 4, 349.99),    -- 4 Monitors
  (2, 5, 4, 129.99);    -- 4 Docks

-- DELIVERY RECEIPTS
INSERT INTO delivery_receipts (order_date, purchase_order_id, company) VALUES
  ('2026-03-02', 1, 'Acme Corp'),
  ('2026-03-04', 2, 'Globex Inc'),
  ('2026-03-06', 3, 'Initech LLC');

-- DELIVERY RECEIPT ITEMS
-- Assume delivery_receipt_id values 1,2,3 in order.
INSERT INTO delivery_receipt_items (delivery_receipt_id, product_id, quantity) VALUES
  -- DR for PO-1001
  (1, 1, 5),
  (1, 2, 10),
  (1, 3, 8),

  -- DR for PO-1002
  (2, 4, 6),
  (2, 5, 6),

  -- DR for PO-1003 (partial delivery)
  (3, 1, 2),
  (3, 4, 2);