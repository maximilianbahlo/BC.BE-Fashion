/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
table 5407683 "Picking Carriage Line"
{
    Caption = 'Picking Carriage Line';
    DrillDownPageID = "Picking Carriage Lines";
    LookupPageID = "Picking Carriage Lines";

    fields
    {
        field(1; "Document No."; Code[10])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
            TableRelation = "Picking Carriage Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(10; Barcode; Code[20])
        {
            Caption = 'Barcode';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                PickingCarriageFunctions_GC.CheckBarcodeOnPickingCarriageLine(Rec);
            end;
        }
        field(11; "Container No."; Code[20])
        {
            Caption = 'Container No.';
            DataClassification = ToBeClassified;
            NotBlank = true;

            trigger OnValidate()
            begin
                PickingCarriageFunctions_GC.CheckContainerNoOnPickingCarriageLine(Rec);
            end;
        }
        field(12; "Package Header exists"; Boolean)
        {
            CalcFormula = Exist("Package Header" WHERE("No." = FIELD(Barcode)));
            Caption = 'Package Header exists';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "RGB Value"; Integer)
        {
            Caption = 'RGB Value';
            DataClassification = ToBeClassified;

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
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(22; "RGB Value (Green)"; Integer)
        {
            Caption = 'RGB Value (Green)';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(23; "RGB Value (Blue)"; Integer)
        {
            Caption = 'RGB Value (Blue)';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(35; Picture; BLOB)
        {
            Caption = 'Picture';
            DataClassification = ToBeClassified;
            SubType = Bitmap;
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
        if Barcode = '' then begin
            Barcode := "Container No.";
        end;
    end;

    var
        PickingCarriageFunctions_GC: Codeunit "Picking Carriage Functions";
        ColorFunctions_GC: Codeunit ColorFunctions_FN;

    procedure ValidateColour(Color_P: Integer)
    var
        OutStream_L: OutStream;
        Width_L: Integer;
        Height_L: Integer;
    begin
        Clear(Picture);
        Picture.CreateOutStream(OutStream_L);
        Width_L := 40;
        Height_L := 25;
        ColorFunctions_GC.CreateImageFromColor(Color_P, Width_L, Height_L, OutStream_L);
    end;
}

