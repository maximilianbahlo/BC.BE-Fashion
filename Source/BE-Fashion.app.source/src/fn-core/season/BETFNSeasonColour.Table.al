/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079405 "BET FN Season Colour"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna DAN 21.11.17 ValidateTableRelation in Colour Code auf ja gesetzt

    Caption = 'Season Colour';
    DrillDownPageId = "BET FN Season Colours";
    LookupPageId = "BET FN Season Colours";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(3; "Season Code"; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season Code.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Code", "Season Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

