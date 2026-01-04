"tenantID" VARCHAR(50) NOT NULL,
    "restaurantID" VARCHAR(50) NOT NULL,
    "userID" VARCHAR(50),
    "tableID" VARCHAR(50),
    "status" VARCHAR(50) DEFAULT 'OPEN',
    "totalAmount" DECIMAL(15, 2) DEFAULT 0,
    "createdAt" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_tenant FOREIGN KEY ("tenantID") REFERENCES "Tenant"("tenantID"),
    CONSTRAINT fk_order_restaurant FOREIGN KEY ("restaurantID") REFERENCES "Restaurant"("restaurantID"),
    CONSTRAINT fk_order_user FOREIGN KEY ("userID") REFERENCES "User"("userID"),
    CONSTRAINT fk_order_table FOREIGN KEY ("tableID") REFERENCES "Table"("tableID")
);

CREATE TABLE "OrderDetail" (
    "orderID" VARCHAR(50) NOT NULL,
    "itemID" VARCHAR(50) NOT NULL,
    "tenantID" VARCHAR(50) NOT NULL,
    "restaurantID" VARCHAR(50) NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "unitPrice" DECIMAL(15, 2) NOT NULL,
    "note" TEXT,
    PRIMARY KEY ("orderID", "itemID"),
    CONSTRAINT fk_orderdetail_order FOREIGN KEY ("orderID") REFERENCES "Order"("orderID") ON DELETE CASCADE,
    CONSTRAINT fk_orderdetail_item FOREIGN KEY ("itemID") REFERENCES "MenuItem"("itemID"),
    CONSTRAINT fk_orderdetail_tenant FOREIGN KEY ("tenantID") REFERENCES "Tenant"("tenantID"),
    CONSTRAINT fk_orderdetail_restaurant FOREIGN KEY ("restaurantID") REFERENCES "Restaurant"("restaurantID")
);

CREATE TABLE "Invoice" (
    "invoiceID" VARCHAR(50) PRIMARY KEY,
    "tenantID" VARCHAR(50) NOT NULL,
    "restaurantID" VARCHAR(50) NOT NULL,
    "orderID" VARCHAR(50) UNIQUE NOT NULL,
    "paymentMethod" VARCHAR(50),
    "amountPaid" DECIMAL(15, 2) NOT NULL,
    "paymentDate" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_invoice_tenant FOREIGN KEY ("tenantID") REFERENCES "Tenant"("tenantID"),
    CONSTRAINT fk_invoice_restaurant FOREIGN KEY ("restaurantID") REFERENCES "Restaurant"("restaurantID"),
    CONSTRAINT fk_invoice_order FOREIGN KEY ("orderID") REFERENCES "Order"("orderID")
);

CREATE INDEX idx_menuitem_category ON "MenuItem"("categoryID");
CREATE INDEX idx_order_user ON "Order"("userID");
CREATE INDEX idx_order_status ON "Order"("status");
CREATE INDEX idx_reservation_bookingtime ON "Reservation"("bookingTime");