#if ONPREM
/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
table 5407643 "BET FN BI Test Tool Parameter"
{
    // BEDAV CLI 27.01.16 Feld hinzugefügt:     7    Processed     Boolean

    Caption = 'BI Test Tool Parameter';

    fields
    {
        field(1; "Request ID"; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = false;
            Caption = 'Request ID';
        }
        field(2; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Sales,Purchase,Inventory,Sales Order,Purchase Order';
            OptionMembers = Sales,Purchase,Inventory,"Sales Order","Purchase Order";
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
        field(5; "Show Errors Only"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Errors Only';
        }
        field(6; "Show Ratio"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Ratio in %';
        }
        field(7; Processed; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Processed';
        }
        field(10; "Item Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Filter';
        }
        field(11; "Brand Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Filter';
        }
        field(12; "Location Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Filter';
        }
        field(13; "Season Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Filter';
        }
        field(14; "Item Category Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Filter';
        }
        field(15; "Main Waregroup Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Filter';
        }
        field(16; "Division Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Filter';
        }
        field(17; "Vendor Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Filter';
        }
        field(18; "Customer Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Filter';
        }
        field(19; "Agent Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent Filter';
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

    trigger OnDelete()
    var
        BITestToolResults_LT: Record "BET FN BI Test Tool Results";
    begin
        BITestToolResults_LT.Reset();
        BITestToolResults_LT.SetRange("Request ID", "Request ID");
        BITestToolResults_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        BITestToolParameter_LT: Record "BET FN BI Test Tool Parameter";
    begin
        BITestToolParameter_LT.Reset();
        if not BITestToolParameter_LT.FindLast() then
            "Request ID" := 1
        else
            "Request ID" := BITestToolParameter_LT."Request ID" + 1;
    end;
}
#endif
