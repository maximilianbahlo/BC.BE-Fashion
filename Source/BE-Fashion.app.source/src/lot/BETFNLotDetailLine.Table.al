/// <summary>
/// [lot]
/// Modules: 
/// </summary>
table 5079210 "BET FN Lot Detail Line"
{
    // BEDAV THK 14.04.16 - Ticket 665: Lotzeileninformationen speichern
    // BEDAV DAN 21.10.16 #744 Farbzähler beim Löschen der Detailzeilen beachten

    Caption = 'Lot Detail Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            NotBlank = true;
            TableRelation = "BET FN Lot Header"."Lot Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(3; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            NotBlank = true;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ItemVariant_LT: Record "Item Variant";
            begin
                Colour := '';
                "Size Run" := '';
                Size := '';
                "Size Sequence" := 0;

                if ItemVariant_LT.Get("Item No.", "Variant Code") then begin
                    Colour := ItemVariant_LT."BET FN Colour";
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Size := ItemVariant_LT."BET FN Size";
                    "Size Sequence" := ItemVariant_LT."BET FN Sequence Size";
                end;
            end;
        }
        field(4; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';

            trigger OnValidate()
            begin
                if Quantity <> xRec.Quantity then
                    "Prev. Quantity" := xRec.Quantity;
            end;
        }
        field(5; "Prev. Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Prev. Quantity';
        }
        field(6; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(8; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(9; "Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
        }
        field(10; "QM Lot Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Type';
            Editable = false;
            OptionCaption = 'Normal Lot,Residual Lot';
            OptionMembers = "Normal Lot","Residual Lot";
        }
        field(11; "Lot Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(12; "Colour Counter"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Counter';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Lot Code", "Variant Code")
        {
            Clustered = true;
            SumIndexFields = Quantity;
        }
        key(Key2; "Item No.", Colour, "Size Run", "Size Sequence", Size)
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Item No.", "Lot Variant Code")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        FashCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        RecRefToCheck_LTR.GetTable(Rec);
        FashCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);

        // BEDAV DAN 21.10.16
        if ("Colour Counter" = 1) and not IsTemporary() then begin
            LotDetailLine_LT.Reset();
            LotDetailLine_LT.SetRange("Item No.", "Item No.");
            LotDetailLine_LT.SetRange("Lot Code", "Lot Code");
            LotDetailLine_LT.SetRange(Colour, Colour);
            LotDetailLine_LT.SetRange("Colour Counter", 0);
            if LotDetailLine_LT.Find('-') then begin
                LotDetailLine_LT."Colour Counter" := 1;
                LotDetailLine_LT.Modify();
            end;
        end;
        // ..BEDAV DAN 21.10.16
    end;

    trigger OnInsert()
    var
        FashCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        RecRefToCheck_LTR.GetTable(Rec);
        FashCheckMgt_LC.CheckModify(RecRefToCheck_LTR);
    end;

    trigger OnModify()
    var
        FashCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        RecRefToCheck_LTR.GetTable(Rec);
        FashCheckMgt_LC.CheckModify(RecRefToCheck_LTR);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

