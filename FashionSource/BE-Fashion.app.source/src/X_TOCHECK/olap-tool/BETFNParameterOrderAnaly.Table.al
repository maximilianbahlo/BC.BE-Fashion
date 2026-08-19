/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407649 "BET FN Parameter Order Analy"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'Param. Order Analysis';
    DataClassification = CustomerContent;
    Access = Public;

    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Request ID"; Integer)
        {
            Caption = 'Request ID';
        }
        field(2; "List ID"; Integer)
        {
            Caption = 'List ID';
        }
        field(3; "Delivery Date from"; Date)
        {
            Caption = 'Delivery Date from';
        }
        field(4; "Delivery Date to"; Date)
        {
            Caption = 'Delivery Date to';
        }
        field(5; "Order Date from"; Date)
        {
            Caption = 'Order Date from';
        }
        field(6; "Order Date to"; Date)
        {
            Caption = 'Order Date to';
        }
        field(7; Processed; Boolean)
        {
            Caption = 'Processed';
        }
        field(10; "Item Filter Text"; Text[250])
        {
            Caption = 'Item Filter Text';
        }
        field(11; "Brand Filter Text"; Text[250])
        {
            Caption = 'Brand Filter Text';
        }
        field(12; "Location Filter Text"; Text[250])
        {
            Caption = 'Location Filter Text';
        }
        field(13; "Season Filter Text"; Text[250])
        {
            Caption = 'Season Filter Text';
        }
        field(14; "Item Category Filter Text"; Text[250])
        {
            Caption = 'Item Category Filter Text';
        }
        field(15; "Main Waregroup Filter Text"; Text[250])
        {
            Caption = 'Main Waregroup Filter Text';
        }
        field(16; "Division Filter Text"; Text[250])
        {
            Caption = 'Division Filter Text';
        }
        field(17; "Vendor Filter Text"; Text[250])
        {
            Caption = 'Vendor Filter Text';
        }
        field(19; "Order Type Filter Text"; Text[250])
        {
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