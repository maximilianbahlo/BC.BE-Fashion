/// <summary>
/// [pmde]
/// Modules:
/// </summary>
table 5407683 "BET FN Picking Carriage Line"
{
    Caption = 'Picking Carriage Line';
    DrillDownPageID = "BET FN Picking Carriage Lines";
    LookupPageID = "BET FN Picking Carriage Lines";

    fields
    {
        field(1; "Document No."; Code[10])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Picking Carriage Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(10; Barcode; Code[20])
        {
            Caption = 'Barcode';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                PickingCarriageFunctions_GC.CheckBarcodeOnPickingCarriageLine(Rec);
            end;
        }
        field(11; "Container No."; Code[20])
        {
            Caption = 'Container No.';
            DataClassification = CustomerContent;
            NotBlank = true;

            trigger OnValidate()
            begin
                PickingCarriageFunctions_GC.CheckContainerNoOnPickingCarriageLine(Rec);
            end;
        }
        field(12; "Package Header exists"; Boolean)
        {
            CalcFormula = Exist("BET FN Package Header" WHERE("No." = FIELD(Barcode)));
            Caption = 'Package Header exists';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "RGB Value"; Integer)
        {
            Caption = 'RGB Value';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
#if ONPREM
                ValidateColour("RGB Value");
#endif
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(21; "RGB Value (Red)"; Integer)
        {
            Caption = 'RGB Value (Red)';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
#if ONPREM
                ValidateColour("RGB Value");
#endif
            end;
        }
        field(22; "RGB Value (Green)"; Integer)
        {
            Caption = 'RGB Value (Green)';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
#if ONPREM
                ValidateColour("RGB Value");
#endif
            end;
        }
        field(23; "RGB Value (Blue)"; Integer)
        {
            Caption = 'RGB Value (Blue)';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
#if ONPREM
                ValidateColour("RGB Value");
#endif
            end;
        }
        field(35; Picture; BLOB)
        {
            Caption = 'Picture';
            DataClassification = CustomerContent;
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
        PickingCarriageFunctions_GC: Codeunit "BET FN Picking Carriage Funcs";
        ColorFunctions_GC: Codeunit "BET FN Colour Functions FN";

    procedure ValidateColour(Color_P: Integer)
    // var
    //     OutStream_L: OutStream;
    //     Width_L: Integer;
    //     Height_L: Integer;
    begin
        // beterna KWE 12.10.21 disabled ...
        //     Clear(Picture);
        //     Picture.CreateOutStream(OutStream_L);
        //     Width_L := 40;
        //     Height_L := 25;
        //     ColorFunctions_GC.CreateImageFromColor(Color_P, Width_L, Height_L, OutStream_L);
        // ... beterna KWE 12.10.21 disabled
    end;
}

