/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407646 "BET FN Rslts Sales Ord Analy"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'Results Sales Order Analysis';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Rec ID"; Integer)
        {
            Caption = 'Rec ID';
        }
        field(2; "Request ID"; Integer)
        {
            Caption = 'Request ID';
        }
        field(3; "Order Type"; Code[10])
        {
            Caption = 'Order Type';
        }
        field(4; "Document No."; Code[10])
        {
            Caption = 'Document No.';
        }
        field(5; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
        }
        field(6; Agent; Code[20])
        {
            Caption = 'Agent';
        }
        field(7; Season; Code[10])
        {
            Caption = 'Season';
        }
        field(8; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
        }
        field(9; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(10; "Item Category"; Code[20])
        {
            Caption = 'Item Category';
        }
        field(100; "Quantity Overall"; Decimal)
        {
            Caption = 'Quantity Overall';
        }
        field(101; "Quantity Outst. Order"; Decimal)
        {
            Caption = 'Quantity Outstanding Order';
        }
        field(102; "Quantity Shipped"; Decimal)
        {
            Caption = 'Quantity Shipped';
        }
        field(103; "Quantity Invoiced"; Decimal)
        {
            Caption = 'Quantity Invoiced';
        }
        field(104; "Quantity Canceled"; Decimal)
        {
            Caption = 'Quantity Canceled';
        }
        field(105; "Quantity Supplied"; Decimal)
        {
            Caption = 'Quantity Supplied';
        }
        field(106; "Quantity Packed"; Decimal)
        {
            Caption = 'Quantity Packed';
        }
        field(107; "Quantity To Pack"; Decimal)
        {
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