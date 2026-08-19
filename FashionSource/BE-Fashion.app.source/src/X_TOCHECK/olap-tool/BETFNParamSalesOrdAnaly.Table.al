/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407645 "BET FN Param Sales Ord Analy"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'Param. Sales Order Analysis';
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
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(4; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(5; "Sort Order"; Enum "BET FN Sort Order")
        {
            Caption = 'Sort Order';
        }
        field(6; "Sort Key"; Enum "BET FN Param Sales Ord An SK")
        {
            Caption = 'Sort Key';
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
        field(18; "Customer Filter Text"; Text[250])
        {
            Caption = 'Customer Filter Text';
        }
        field(19; "Order Type Filter Text"; Text[250])
        {
            Caption = 'Order Type Filter Text';
        }
        field(20; "Agent Filter Text"; Text[250])
        {
            Caption = 'Agent Filter Text';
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