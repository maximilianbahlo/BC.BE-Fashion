/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
table 5407643 "BET FN BI Test Tool Parameter"
{
    // BEDAV CLI 27.01.16 Feld hinzugefügt:     7    Processed     Boolean

    Caption = 'BI Test Tool Parameter';
    DataClassification = CustomerContent;
    Permissions =
        tabledata "BET FN BI Test Tool Parameter" = R,
        tabledata "BET FN BI Test Tool Results" = RD;
    fields
    {
        field(1; "Request ID"; Integer)
        {
            AutoIncrement = false;
            Caption = 'Request ID';
        }
        field(2; "Line Type"; Enum "BET FN BI Test Tool Par Ln Tps")
        {
            Caption = 'Line Type';
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(4; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(5; "Show Errors Only"; Boolean)
        {
            Caption = 'Show Errors Only';
        }
        field(6; "Show Ratio"; Boolean)
        {
            Caption = 'Show Ratio in %';
        }
        field(7; Processed; Boolean)
        {
            Caption = 'Processed';
        }
        field(10; "Item Filter"; Text[250])
        {
            Caption = 'Item Filter';
        }
        field(11; "Brand Filter"; Text[250])
        {
            Caption = 'Brand Filter';
        }
        field(12; "Location Filter"; Text[250])
        {
            Caption = 'Location Filter';
        }
        field(13; "Season Filter"; Text[250])
        {
            Caption = 'Season Filter';
        }
        field(14; "Item Category Filter"; Text[250])
        {
            Caption = 'Item Category Filter';
        }
        field(15; "Main Waregroup Filter"; Text[250])
        {
            Caption = 'Main Waregroup Filter';
        }
        field(16; "Division Filter"; Text[250])
        {
            Caption = 'Division Filter';
        }
        field(17; "Vendor Filter"; Text[250])
        {
            Caption = 'Vendor Filter';
        }
        field(18; "Customer Filter"; Text[250])
        {
            Caption = 'Customer Filter';
        }
        field(19; "Agent Filter"; Text[250])
        {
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
        BITestToolResults: Record "BET FN BI Test Tool Results";
    begin
        BITestToolResults.Reset();
        BITestToolResults.SetRange("Request ID", "Request ID");
        BITestToolResults.DeleteAll();
    end;

    trigger OnInsert()
    var
        BITestToolParameter: Record "BET FN BI Test Tool Parameter";
    begin
        BITestToolParameter.Reset();
        if not BITestToolParameter.FindLast() then
            "Request ID" := 1
        else
            "Request ID" := BITestToolParameter."Request ID" + 1;
    end;
}