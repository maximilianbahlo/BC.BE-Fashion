/// <summary>
/// [brand]
/// Modules: [be-commerce]
/// </summary>
table 5079226 "BET FN Brand"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Brand Code';
    DrillDownPageID = "BET FN Brands List";
    LookupPageID = "BET FN Brands List";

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
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Picture2 (MediaSet)';
        }
        field(5; Picture2; MediaSet)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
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

    trigger OnModify()
    begin
        // [be-commerce] Create webshop change queue entry if brand is modified
        CreateWebshopChangeQueue();
    end;

    /// <summary>
    /// Create webshop change queue entry if brand is modified
    /// </summary>
    local procedure CreateWebshopChangeQueue()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNWSMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // xRec = Rec, wenn modify(true) aus code und nicht aus page ausgeführt wird
        BETFNBrand.Get(xRec.Code);
        BETFNWSMgt_LC.CallUpdateBrandFromBrand(BETFNBrand, Rec, '');
    end;
}

