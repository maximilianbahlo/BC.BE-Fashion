#if ONPREM
/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407647 "BET FN Param Chief Exectv Info"
{
    // FN CLI 22.02.16 Objekt angelegt

    Caption = 'Param. Chief Executive Info';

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
        field(5; "Show Size Matrix"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Size Matrix';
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
            OptionCaption = 'Item No.,Main Waregroup,Item Category,Sales Quantity,Sales Value,Sales Margin,Inventory Quantity,Gross Profit,LUG';
            OptionMembers = "Item No.","Main Waregroup","Item Category","Sales Quantity","Sales Value","Sales Margin","Inventory Quantity","Gross Profit",LUG;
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
        field(18; "Customer Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Filter Text';
        }
        field(19; "Order Type Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type Filter Text';
        }
        field(20; "Agent Filter Text"; Text[250])
        {
            DataClassification = CustomerContent;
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
#endif
