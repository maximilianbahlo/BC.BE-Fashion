/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407657 "BET FN Results Order Analysis"
{
    // FN CLI 22.01.16 Objekt erstellt

    Caption = 'Results Order Analysis';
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
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(4; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(5; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(6; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
        }
        field(7; "Season Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
        }
        field(8; "Order Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Code';
        }
        field(10; "Document No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(11; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(12; "Delivery Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Date';
        }
        field(13; "Total Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Quantity';
        }
        field(14; "Quantity Outst. Order"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Outst. Order';
        }
        field(15; "Quantity Advice"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Advice';
        }
        field(16; "Total Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Amount';
        }
        field(17; "Amount Outst. Order"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount Outst. Order';
        }
        field(18; "Sales Gross Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Gross Amount';
        }
        field(19; "Sales Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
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