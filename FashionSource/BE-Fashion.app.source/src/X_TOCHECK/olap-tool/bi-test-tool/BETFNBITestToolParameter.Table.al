/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
table 5407643 "BET FN BI Test Tool Parameter"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'BI Test Tool Parameter';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN BI Test Tool List";
    DrillDownPageId = "BET FN BI Test Tool List";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "BET FN BI Test Tool Parameter" = R,
        tabledata "BET FN BI Test Tool Results" = d;
    fields
    {
        field(1; "Request ID"; Integer)
        {
            AutoIncrement = false;
            Caption = 'Request ID';
            ToolTip = 'Specifies the value of the Request ID field.';
        }
        field(2; "Line Type"; Enum "BET FN BI Test Tool Par Ln Tps")
        {
            Caption = 'Line Type';
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the value of the Start Date field.';
        }
        field(4; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the value of the End Date field.';
        }
        field(5; "Show Errors Only"; Boolean)
        {
            Caption = 'Show Errors Only';
            ToolTip = 'Specifies the value of the Show Errors Only field.';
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
            ToolTip = 'Specifies the value of the Item Filter field.';
        }
        field(11; "Brand Filter"; Text[250])
        {
            Caption = 'Brand Filter';
            ToolTip = 'Specifies the value of the Brand Filter field.';
        }
        field(12; "Location Filter"; Text[250])
        {
            Caption = 'Location Filter';
            ToolTip = 'Specifies the value of the Location Filter field.';
        }
        field(13; "Season Filter"; Text[250])
        {
            Caption = 'Season Filter';
            ToolTip = 'Specifies the value of the Season Filter field.';
        }
        field(14; "Item Category Filter"; Text[250])
        {
            Caption = 'Item Category Filter';
            ToolTip = 'Specifies the value of the Item Category Filter field.';
        }
        field(15; "Main Waregroup Filter"; Text[250])
        {
            Caption = 'Main Waregroup Filter';
            ToolTip = 'Specifies the value of the Main Waregroup Filter field.';
        }
        field(16; "Division Filter"; Text[250])
        {
            Caption = 'Division Filter';
            ToolTip = 'Specifies the value of the Division Filter field.';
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