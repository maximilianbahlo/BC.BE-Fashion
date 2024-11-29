/// <summary>
/// [brand]
/// Modules:
/// </summary>
table 5079226 "BET FN Brand"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Brand Code';
    DrillDownPageId = "BET FN Brands List";
    LookupPageId = "BET FN Brands List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'USC 30.11.11 Text => Code, 30.04.2013 Property NotBlank YES';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; "Own Brand"; Boolean)
        {
            Caption = 'Own Brand';
            ToolTip = 'Specifies if the brand is a home brand.';
        }
        field(3; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(5; Picture2; MediaSet)
        {
            Caption = 'Picture';
            ToolTip = 'Specifies the Picture.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; Code, Description, Picture2)
        {
        }
    }

    trigger OnDelete()
    var
        BrandAssi_LT: Record "BET FN Brands Assigned";
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        RecRefToCheck_LTR.GetTable(Rec);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);

        BrandAssi_LT.Reset();
        BrandAssi_LT.SetRange("Brand Code", Code);
        BrandAssi_LT.DeleteAll();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

