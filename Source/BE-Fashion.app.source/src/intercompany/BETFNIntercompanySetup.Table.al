/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
table 5232605 "BET FN Intercompany Setup"
{
    // BEDAV THK 28.02.17 - Feld 11

    Caption = 'IC Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(7; "Post Whse. Receipts"; Boolean)
        {
            Caption = 'Post Whse. Receipts';
            ToolTip = 'Specifies if warehouse receipts are posted.';
        }
        field(8; "Post Purchase Invoice"; Boolean)
        {
            Caption = 'Post Purchase Invoice';
            ToolTip = 'Specifies if Purchase Invoices are posted.';
        }
        field(9; "Allow SalesInv no prev. Shipm."; Boolean)
        {
            Caption = 'Allow SalesInv no prev. Shipm.';
            ToolTip = 'Specifies if Sales Invoices without previous Sales Shipment are allowed.';
        }
        field(10; "Allow SalesCM no prev. RetRec"; Boolean)
        {
            Caption = 'Allow SalesCM no prev. RetRec';
            ToolTip = 'Specifies if Sales Credit Memos without previous Return Receipts are allowed.';
        }
        field(11; "Post Purchase Credit Memo"; Boolean)
        {
            Caption = 'Post Purchase Credit Memo';
            Description = 'BEDAV THK 28.02.17';
            ToolTip = 'Specifies if Purchase Credit Memos will be posted';
        }
        field(12; "Use Fashion IC"; Boolean)
        {
            Caption = 'Use Fashion IC';
            Description = 'beterna SKe 27.06.2019';
            ToolTip = 'Specifies if BE-terna Fashion IC is used instead of default Business Central IC.';
        }
        field(13; "IC Drop Shipping"; Boolean)
        {
            Caption = 'IC Drop Shipping';
            ToolTip = 'Specifies that intercompany and drop shipment is used combined.';
        }
        field(14; "Vendor No"; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the vendor for the intercompany purchase order.';
        }
        field(15; "Order Type Variable"; Code[20])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the order type (var.) for the intercompany purchase order.';
        }
        field(16; "Ignore Invoicing Sequence"; Boolean)
        {
            Caption = 'Ignore Invoicing Sequence';
            ToolTip = 'Specifies that the sequence of invoicing while using drop shipment can be ignored.';
            trigger OnValidate()
            var
                BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
            begin
                BETFNICDropShippingMgt.ShowIgnoreInvoiceSequenceWarning(Rec, xRec);
            end;
        }
        field(17; "Price Calc. Options"; Enum "BET FN ICDS Price Calc. Opt.")
        {
            Caption = 'Price Calculation Options';
            ToolTip = 'Specifies the method to use calculation the purchase price of the ic drop shipment purchase order.';
        }
        field(18; Reduction; Decimal)
        {
            Caption = 'Reduction';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the reduction percentage when using the price calculation option Reduction.';
        }
        field(2; "Use IC Transfer Order"; Boolean)
        {
            Caption = 'Use IC Transfer Order';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the value of the Use IC Transfer Order field.';
        }
        field(3; "Post Sales invoice"; Boolean)
        {
            Caption = 'Post Sales Invoice';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if Sales Invoices are posted.';
        }

    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

