/// <summary>
/// [washing-labels]
/// Modules: 
/// </summary>
table 5138714 "BET FN Washing Labels Assigned"
{
    // BEDAV USC 07.06.13 ValidateTableRelation und TestTableRelation auf wieder auf Default-Wert gesetzt
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz

    Caption = 'Assigned Washing Labels';
    DrillDownPageID = "BET FN Assigned Washing Labels";
    LookupPageID = "BET FN Assigned Washing Labels";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Washing Label Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Washing Label Code';
            NotBlank = true;
            TableRelation = "BET FN Washing Labels";

            trigger OnValidate()
            var
                WashingLabels_LT: Record "BET FN Washing Labels";
            begin
                //beterna FD 09.03.17...
                if WashingLabels_LT.Get("Washing Label Code") then
                    Sequence := WashingLabels_LT.Sequence;
                //...beterna FD 09.03.17
            end;
        }
        field(5; "Washing Label Type"; Option)
        {

            CalcFormula = Lookup("BET FN Washing Labels"."Washing Type" WHERE(Code = FIELD("Washing Label Code")));
            Caption = 'Type';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = 'Washing,Drying,Ironing,Dry Cleaning,Bleaching,Misc';
            OptionMembers = Washing,Drying,Ironing,"Dry Cleaning",Bleaching,Misc;
        }
        field(6; "Washing Label Description"; Text[30])
        {

            CalcFormula = Lookup("BET FN Washing Labels".Description WHERE(Code = FIELD("Washing Label Code")));
            Caption = 'Washing Label Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; Picture; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            SubType = Bitmap;
        }
        field(11; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
            Description = 'beterna FD 09.03.17';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Washing Label Code")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; Sequence)
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        Item_LT: Record Item;
    begin
        Item_LT.Get("Item No.");
        TestField("Washing Label Code");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure GetPicture()
    var
        WashingLabels_LT: Record "BET FN Washing Labels";
        InStream_L: InStream;
        OutStream_L: OutStream;
    begin
        WashingLabels_LT.Reset();
        if WashingLabels_LT.Get("Washing Label Code") then begin
            WashingLabels_LT.CalcFields(Picture);
            if WashingLabels_LT.Picture.HasValue() then begin
                WashingLabels_LT.Picture.CreateInStream(InStream_L);
                Picture.CreateOutStream(OutStream_L);
                CopyStream(OutStream_L, InStream_L);
                CalcFields(Picture);
            end;
        end;
    end;
}

