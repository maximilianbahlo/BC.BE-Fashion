/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
table 5138714 "BET FN Washing Labels Assigned"
{
    // BEDAV USC 07.06.13 ValidateTableRelation und TestTableRelation auf wieder auf Default-Wert gesetzt
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz

    Caption = 'Assigned Washing Labels';
    DrillDownPageId = "BET FN Assigned Washing Labels";
    LookupPageId = "BET FN Assigned Washing Labels";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Washing Label Code"; Code[10])
        {
            Caption = 'Washing Label Code';
            NotBlank = true;
            TableRelation = "BET FN Washing Labels";
            ToolTip = 'Specifies the Washing Label Code.';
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
        field(5; "Washing Label Type"; Enum "BET FN Washing Type")
        {
            CalcFormula = lookup("BET FN Washing Labels"."Washing Type" where(Code = field("Washing Label Code")));
            Caption = 'Type';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Washing Label Type.';
        }
        field(6; "Washing Label Description"; Text[30])
        {
            CalcFormula = lookup("BET FN Washing Labels".Description where(Code = field("Washing Label Code")));
            Caption = 'Washing Label Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Washing Label Description.';
        }
        field(10; Picture; Blob)
        {
            Caption = 'Picture';
            Subtype = Bitmap;
            ObsoleteState = Pending;
            ObsoleteReason = '#33566 Resolve washing label warnings. Field will be replaced by "Picture Media"';
            ObsoleteTag = '24.4';
        }
        field(11; Sequence; Integer)
        {
            Caption = 'Sequence';
            Description = 'beterna FD 09.03.17';
            ToolTip = 'Specifies the Sequence.';
        }
        field(12; "Picture Media"; Media)
        {
            Caption = 'Picture Media';
            ToolTip = 'Specifies the Picture.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Washing Label Code")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; Sequence)
        {
            MaintainSiftIndex = false;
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

    [Obsolete('#33540 Resolve warnings. Function will be removed, because of no references.', '24.4')]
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

