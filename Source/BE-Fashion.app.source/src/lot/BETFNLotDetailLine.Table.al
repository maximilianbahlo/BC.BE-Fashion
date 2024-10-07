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
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';
            NotBlank = true;
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
        }
        field(3; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            NotBlank = true;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ItemVariant: Record "Item Variant";
            begin
                Colour := '';
                "Size Run" := '';
                Size := '';
                "Size Sequence" := 0;

                if ItemVariant.Get("Item No.", "Variant Code") then begin
                    Colour := ItemVariant."BET FN Colour";
                    "Size Run" := ItemVariant."BET FN Size Run";
                    Size := ItemVariant."BET FN Size";
                    "Size Sequence" := ItemVariant."BET FN Sequence Size";
                end;
            end;
        }
        field(4; Quantity; Decimal)
        {
            Caption = 'Quantity';

            trigger OnValidate()
            begin
                if Quantity <> xRec.Quantity then
                    "Prev. Quantity" := xRec.Quantity;
            end;
        }
        field(5; "Prev. Quantity"; Decimal)
        {
            Caption = 'Prev. Quantity';
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(8; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(9; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
        }
        field(10; "QM Lot Type"; Option)
        {
            Caption = 'Lot Type';
            Editable = false;
            OptionCaption = 'Normal Lot,Residual Lot';
            OptionMembers = "Normal Lot","Residual Lot";
        }
        field(11; "Lot Variant Code"; Code[10])
        {
            Caption = 'Lot Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(12; "Colour Counter"; Integer)
        {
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Item No.", "Lot Variant Code")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck: RecordRef;
    begin
        RecRefToCheck.GetTable(Rec);
        BETFNFashionCheckMgt.CheckDelete(RecRefToCheck);

        if ("Colour Counter" = 1) and not IsTemporary() then begin
            BETFNLotDetailLine.Reset();
            BETFNLotDetailLine.SetRange("Item No.", "Item No.");
            BETFNLotDetailLine.SetRange("Lot Code", "Lot Code");
            BETFNLotDetailLine.SetRange(Colour, Colour);
            BETFNLotDetailLine.SetRange("Colour Counter", 0);
            if BETFNLotDetailLine.Find('-') then begin
                BETFNLotDetailLine."Colour Counter" := 1;
                BETFNLotDetailLine.Modify();
            end;
        end;
    end;

    trigger OnInsert()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck: RecordRef;
    begin
        RecRefToCheck.GetTable(Rec);
        BETFNFashionCheckMgt.CheckModify(RecRefToCheck);
    end;

    trigger OnModify()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck: RecordRef;
    begin
        RecRefToCheck.GetTable(Rec);
        BETFNFashionCheckMgt.CheckModify(RecRefToCheck);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

