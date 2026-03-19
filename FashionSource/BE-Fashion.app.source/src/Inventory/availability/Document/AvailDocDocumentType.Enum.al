namespace BeTerna.Fashion.Inventory.Availability.Document;

enum 5079339 "Avail Doc Document Type" implements "I Availability Document Calculation"
{
    Extensible = true;
    Access = Public;

    value(0; "Sales Order")
    {
        Caption = 'Sales Order';
        Implementation = "I Availability Document Calculation" = "Avail Doc Sales Order";
    }
    value(1; "Block Order")
    {
        Caption = 'Block Order';
        Implementation = "I Availability Document Calculation" = "Avail Doc Sales Order B";
    }
    value(2; "Warehouse Shpmt.")
    {
        Caption = 'Warehouse Shipment';
        Implementation = "I Availability Document Calculation" = "Avail Doc Whse Shpt";
    }
    value(3; "Transfer Shpmt.")
    {
        Caption = 'Transfer Shipment';
        Implementation = "I Availability Document Calculation" = "Avail Doc Transfer Shpt";
    }
    value(4; "Assembly Neg. Adjmt.")
    {
        Caption = 'Assembly Negative Adjustment';
        Implementation = "I Availability Document Calculation" = "Avail Doc Assemb Ingr";
    }
    value(5; "Production Order Component")
    {
        Caption = 'Production Order Component';
        Implementation = "I Availability Document Calculation" = "Avail Doc Prod Comp";
    }
    value(6; "Purchase Order")
    {
        Caption = 'Purchase Order';
        Implementation = "I Availability Document Calculation" = "Avail Doc Purchase";
    }
    value(7; Advice)
    {
        Caption = 'Advice';
        Implementation = "I Availability Document Calculation" = "Avail Doc Advice";
    }
    value(8; "Transfer Rcpt.")
    {
        Caption = 'Transfer Receipt';
        Implementation = "I Availability Document Calculation" = "Avail Doc Transfer Rcpt";
    }
    value(9; "Assembly Pos. Adjmt.")
    {
        Caption = 'Assembly Positive Adjustment';
        Implementation = "I Availability Document Calculation" = "Avail Doc Assemb Item";
    }
    value(10; "Production Order")
    {
        Caption = 'Production Order';
        Implementation = "I Availability Document Calculation" = "Avail Doc Production";
    }
    value(11; "Item Ledger")
    {
        Caption = 'Item Ledger';
        Implementation = "I Availability Document Calculation" = "Avail Doc Item Ledger";
    }
}
