/// <summary>
/// [brand]
/// Modules: 
/// </summary>
table 5079226 Brand
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Brand';
    DrillDownPageID = "Brands List";
    LookupPageID = "Brands List";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            Description = 'USC 30.11.11 Text => Code, 30.04.2013 Property NotBlank YES';
            NotBlank = true;
        }
        field(2; "Own Brand"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Own Brand';
        }
        field(3; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; Picture; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            SubType = Bitmap;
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
    }

    trigger OnDelete()
    var
        BrandAssi_LT: Record "Brands Assigned";
        FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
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

