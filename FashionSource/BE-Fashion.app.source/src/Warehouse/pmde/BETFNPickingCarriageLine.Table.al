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
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[10])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Picking Carriage Header"."No.";
            ToolTip = 'Specifies the Document No. for this Document.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; Barcode; Code[20])
        {
            Caption = 'Barcode';
            ToolTip = 'Specifies the Barcode for the container no.! This Field is intial insert by the Container No.';
            trigger OnValidate()
            begin
                PickingCarriageFunctions_GC.CheckBarcodeOnPickingCarriageLine(Rec);
            end;
        }
        field(11; "Container No."; Code[20])
        {
            Caption = 'Container No.';
            NotBlank = true;
            ToolTip = 'Specifies the Container No. for this Line. This must be unique!';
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
            ToolTip = 'Specifies the Barcode for the container no.! This Field is intial insert by the Container No.';
        }
        field(20; "RGB Value"; Integer)
        {
            Caption = 'RGB Value';
            ToolTip = 'Specifies the RGB Value.';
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
            ToolTip = 'Specifies the red RGB Value.';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(22; "RGB Value (Green)"; Integer)
        {
            Caption = 'RGB Value (Green)';
            ToolTip = 'Specifies the green RGB Value.';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(23; "RGB Value (Blue)"; Integer)
        {
            Caption = 'RGB Value (Blue)';
            ToolTip = 'Specifies the blue RGB Value.';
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
            ToolTip = 'Specifies the picture for container no, to show the correct container in process.';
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