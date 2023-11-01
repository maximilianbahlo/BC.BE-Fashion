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
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(7; "Post Whse. Receipts"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Whse. Receipts';
        }
        field(8; "Post Purchase Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Purchase Invoice';
        }
        field(9; "Allow SalesInv no prev. Shipm."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow SalesInv no prev. Shipm.';
        }
        field(10; "Allow SalesCM no prev. RetRec"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow SalesCM no prev. RetRec';
        }
        field(11; "Post Purchase Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Purchase Credit Memo';
            Description = 'BEDAV THK 28.02.17';
        }
        field(12; "Use Fashion IC"; Boolean)
        {
            Caption = 'Use Fashion IC';
            DataClassification = CustomerContent;
            Description = 'beterna SKe 27.06.2019';
        }
        field(13; "IC Drop Shipping"; Boolean)
        {
            Caption = 'IC Drop Shipping';
            DataClassification = CustomerContent;
        }
        field(14; "Vendor No"; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
        }
        field(15; "Order Type Variable"; Code[20])
        {
            Caption = 'Order Type (variable)';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(16; "Ignore Invoicing Sequence"; Boolean)
        {
            Caption = 'Ignore Invoicing Sequence';
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
        }
        field(18; "Reduction"; Decimal)
        {
            Caption = 'Reduction';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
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

