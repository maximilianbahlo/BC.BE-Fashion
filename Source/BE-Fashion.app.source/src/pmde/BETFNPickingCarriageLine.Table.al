/// <summary>
/// [pmde]
/// Modules:
/// </summary>
table 5407683 "BET FN Picking Carriage Line"
{
    Caption = 'Picking Carriage Line';
    DrillDownPageId = "BET FN Picking Carriage Lines";
    LookupPageId = "BET FN Picking Carriage Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[10])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Picking Carriage Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; Barcode; Code[20])
        {
            Caption = 'Barcode';

            trigger OnValidate()
            begin
                PickingCarriageFunctions_GC.CheckBarcodeOnPickingCarriageLine(Rec);
            end;
        }
        field(11; "Container No."; Code[20])
        {
            Caption = 'Container No.';
            NotBlank = true;

            trigger OnValidate()
            begin
                PickingCarriageFunctions_GC.CheckContainerNoOnPickingCarriageLine(Rec);
            end;
        }
        field(12; "Package Header exists"; Boolean)
        {
            CalcFormula = exist("BET FN Package Header" where("No." = field(Barcode)));
            Caption = 'Package Header exists';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "RGB Value"; Integer)
        {
            Caption = 'RGB Value';

            trigger OnValidate()
            begin
                ValidateColour("RGB Value");
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(21; "RGB Value (Red)"; Integer)
        {
            Caption = 'RGB Value (Red)';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(22; "RGB Value (Green)"; Integer)
        {
            Caption = 'RGB Value (Green)';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(23; "RGB Value (Blue)"; Integer)
        {
            Caption = 'RGB Value (Blue)';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(35; Picture; Blob)
        {
            Caption = 'Picture';
            Subtype = Bitmap;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; Barcode)
        {
        }
        key(Key3; "Container No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        PickingCarriageFunctions_GC.CheckBeforeDeleteLine(Rec, true);
    end;

    trigger OnInsert()
    begin
        if Barcode = '' then
            Barcode := "Container No.";
    end;

    var
        ColorFunctions_GC: Codeunit "BET FN Colour Functions FN";
        PickingCarriageFunctions_GC: Codeunit "BET FN Picking Carriage Funcs";

    /// <summary>
    /// ValidateColour.
    /// </summary>
    /// <param name="Color_P">Integer.</param>
    procedure ValidateColour(Color_P: Integer)
    var
        PictureOutStream: OutStream;
    begin

        Clear(Picture);
        Picture.CreateOutStream(PictureOutStream);
        ColorFunctions_GC.CreateColourImage(Rec."RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)", PictureOutStream);
    end;
}

