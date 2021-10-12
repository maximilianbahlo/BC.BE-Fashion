#if ONPREM
/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407612 "BET FN Param Sales Analy Item"
{
    // BEDAV CLI 18.08.15 Felder 20, 21 hinzugefügt

    Caption = 'Parameter Sales Analysis Item';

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
        field(3; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(4; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(5; Top; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Top';
        }
        field(6; "Sort Order"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sort Order';
            OptionCaption = 'ascending,descending';
            OptionMembers = "ascending","descending";
        }
        field(7; "Sort Key"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sort Key';
            OptionCaption = 'Item No.,Description,Sales Quantity,Sales Value,Inventory Quantity,Inventory Value,Sales Quote,Margin,Inventory Turnover';
            OptionMembers = "Item No.",Description,"Sales Quantity","Sales Value","Inventory Quantity","Inventory Value","Sales Quote",Margin,"Inventory Turnover";
        }
        field(8; Processed; Boolean)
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
        field(20; "Year Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Year';
        }
        field(21; "Month Description"; Text[250])
        {
            DataClassification = CustomerContent;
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
#endif
