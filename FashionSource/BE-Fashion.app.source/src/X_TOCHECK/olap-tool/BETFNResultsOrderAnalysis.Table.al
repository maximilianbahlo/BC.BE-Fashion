/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407657 "BET FN Results Order Analysis"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'Results Order Analysis';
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
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(4; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
        }
        field(5; Size; Code[10])
        {
            Caption = 'Size';
        }
        field(6; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
        }
        field(7; "Season Code"; Code[10])
        {
            Caption = 'Season Code';
        }
        field(8; "Order Code"; Code[10])
        {
            Caption = 'Order Code';
        }
        field(10; "Document No."; Code[10])
        {
            Caption = 'Document No.';
        }
        field(11; "Order Date"; Date)
        {
            Caption = 'Order Date';
        }
        field(12; "Delivery Date"; Date)
        {
            Caption = 'Delivery Date';
        }
        field(13; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
        }
        field(14; "Quantity Outst. Order"; Decimal)
        {
            Caption = 'Quantity Outst. Order';
        }
        field(15; "Quantity Advice"; Decimal)
        {
            Caption = 'Quantity Advice';
        }
        field(16; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
        }
        field(17; "Amount Outst. Order"; Decimal)
        {
            Caption = 'Amount Outst. Order';
        }
        field(18; "Sales Gross Amount"; Decimal)
        {
            Caption = 'Sales Gross Amount';
        }
        field(19; "Sales Gross Profit"; Decimal)
        {
            Caption = 'Sales Gross Profit';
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