/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079209 "BET FN Item Category Size Run"
{
    // beterna USC 28.02.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Item Category Size Run';
    DataCaptionFields = "Item Category Code", "Size Run";
    DrillDownPageId = "BET FN Item Category Size Runs";
    LookupPageId = "BET FN Item Category Size Runs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'USC 28.02.18 Code10 => Code20';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(2; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(4; "Description Size Run"; Text[30])
        {

            CalcFormula = lookup("BET FN Size Runs Total".Description where(Code = field("Size Run")));
            Caption = 'Description Size Run';
            Description = 'nicht benutzt';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Size Run Description.';
        }
    }

    keys
    {
        key(Key1; "Item Category Code", "Size Run")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

