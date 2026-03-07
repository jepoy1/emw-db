```mermaid
erDiagram
    PRODUCTS {
        int id
        varchar name
        varchar description
    }

    PURCHASE_ORDERS {
        int id
        varchar po_number
        date order_date
        varchar company
        enum delivery_status
        enum payment_status
    }

    PURCHASE_ORDER_ITEMS {
        int id
        int purchase_order_id
        int product_id
        int quantity
        decimal unit_price
    }

    SALES_INVOICES {
        int id
        varchar invoice_number
        date invoice_date
        int purchase_order_id
        varchar company
        enum payment_status
    }

    SALES_INVOICE_ITEMS {
        int id
        int sales_invoice_id
        int product_id
        int quantity
        decimal unit_price
    }

    PRODUCTS ||--o{ PURCHASE_ORDER_ITEMS : "in P.O."
    PURCHASE_ORDERS ||--o{ PURCHASE_ORDER_ITEMS : "has items"

    PRODUCTS ||--o{ SALES_INVOICE_ITEMS : "in invoice"
    SALES_INVOICES ||--o{ SALES_INVOICE_ITEMS : "has items"

    PURCHASE_ORDERS ||--o{ SALES_INVOICES : "can have"