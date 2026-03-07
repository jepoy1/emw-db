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

    DELIVERY_RECEIPTS {
        int delivery_receipt_id
        date order_date
        int purchase_order_id
        varchar company
    }

    DELIVERY_RECEIPT_ITEMS {
        int id
        int delivery_receipt_id
        int product_id
        int quantity
    }

    PRODUCTS ||--o{ PURCHASE_ORDER_ITEMS      : "in P.O."
    PURCHASE_ORDERS ||--o{ PURCHASE_ORDER_ITEMS : "has items"

    PRODUCTS ||--o{ SALES_INVOICE_ITEMS       : "in invoice"
    SALES_INVOICES ||--o{ SALES_INVOICE_ITEMS : "has items"

    PRODUCTS ||--o{ DELIVERY_RECEIPT_ITEMS    : "in receipt"
    DELIVERY_RECEIPTS ||--o{ DELIVERY_RECEIPT_ITEMS : "has items"

    PURCHASE_ORDERS ||--o{ SALES_INVOICES     : "can have"
    PURCHASE_ORDERS ||--o{ DELIVERY_RECEIPTS  : "can have"
```