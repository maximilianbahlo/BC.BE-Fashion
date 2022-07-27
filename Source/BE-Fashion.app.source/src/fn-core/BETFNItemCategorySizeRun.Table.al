/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079209 "BET FN Item Category Size Run"
{
    // beterna USC 28.02.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Item Category Size Run';
    DataCaptionFields = "Item Category Code", "Size Run";
    DrillDownPageID = "BET FN Item Category Size Runs";
    LookupPageID = "BET FN Item Category Size Runs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'USC 28.02.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
        }
        field(4; "Description Size Run"; Text[30])
        {

            CalcFormula = Lookup("BET FN Size Runs Total".Description WHERE(Code = FIELD("Size Run")));
            Caption = 'Description Size Run';
            Description = 'nicht benutzt';
            Editable = false;
            FieldClass = FlowField;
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

