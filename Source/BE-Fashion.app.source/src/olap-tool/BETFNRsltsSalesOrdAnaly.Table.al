/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407646 "BET FN Rslts Sales Ord Analy"
{
    // FN CLI 22.02.16 Objekt angelegt

    Caption = 'Results Sales Order Analysis';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Rec ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Rec ID';
        }
        field(2; "Request ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Request ID';
        }
        field(3; "Order Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type';
        }
        field(4; "Document No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(5; "Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
        }
        field(6; Agent; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent';
        }
        field(7; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season';
        }
        field(8; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
        }
        field(9; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(10; "Item Category"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category';
        }
        field(100; "Quantity Overall"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Overall';
        }
        field(101; "Quantity Outst. Order"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Outstanding Order';
        }
        field(102; "Quantity Shipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Shipped';
        }
        field(103; "Quantity Invoiced"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Invoiced';
        }
        field(104; "Quantity Canceled"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Canceled';
        }
        field(105; "Quantity Supplied"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Supplied';
        }
        field(106; "Quantity Packed"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Packed';
        }
        field(107; "Quantity To Pack"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity To Pack';
        }
    }

    keys
    {
        key(Key1; "Rec ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}