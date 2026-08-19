/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407612 "BET FN Param Sales Analy Item"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'Parameter Sales Analysis Item';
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
        field(5; Top; Integer)
        {
            Caption = 'Top';
        }
        field(6; "Sort Order"; Enum "BET FN Sort Order")
        {
            Caption = 'Sort Order';
        }
        field(7; "Sort Key"; Enum "BET FN Sales Any Dyn Sort Key")
        {
            Caption = 'Sort Key';
        }
        field(8; Processed; Boolean)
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
        field(20; "Year Description"; Text[250])
        {
            Caption = 'Year';
        }
        field(21; "Month Description"; Text[250])
        {
            Caption = 'Month';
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