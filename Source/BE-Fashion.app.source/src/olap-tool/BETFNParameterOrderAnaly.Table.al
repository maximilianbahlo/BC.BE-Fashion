/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407649 "BET FN Parameter Order Analy"
{
    // FN CLI 22.02.16 Objekt angelegt

    Caption = 'Param. Order Analysis';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Request ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Request ID';
        }
        field(2; "List ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'List ID';
        }
        field(3; "Delivery Date from"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Date from';
        }
        field(4; "Delivery Date to"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Date to';
        }
        field(5; "Order Date from"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date from';
        }
        field(6; "Order Date to"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date to';
        }
        field(7; Processed; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Processed';
        }
        field(10; "Item Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Filter Text';
        }
        field(11; "Brand Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Filter Text';
        }
        field(12; "Location Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Filter Text';
        }
        field(13; "Season Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Filter Text';
        }
        field(14; "Item Category Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Filter Text';
        }
        field(15; "Main Waregroup Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Filter Text';
        }
        field(16; "Division Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Filter Text';
        }
        field(17; "Vendor Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Filter Text';
        }
        field(19; "Order Type Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type Filter Text';
        }
    }

    keys
    {
        key(Key1; "Request ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}