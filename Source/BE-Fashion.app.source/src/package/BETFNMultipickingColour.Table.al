/// <summary>
/// [package]
/// Modules: 
/// </summary>
table 5407676 "BET FN Multipicking Colour"
{
    // beterna KWE 25.04.19 - Code-Isolierung: .NET Codeunit entfernt und durch ColorFunctions_GC ersetzt

    Caption = 'Multipicking Colour';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Multipicking Colours";
    LookupPageID = "BET FN Multipicking Colours";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sequence';
        }
        field(5138670; "RGB Value"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value';

            trigger OnValidate()
            begin
                ValidateColour("RGB Value");
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(5138671; "RGB Value (Red)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Red)';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(5138672; "RGB Value (Green)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Green)';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
            end;
        }
        field(5138673; "RGB Value (Blue)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Blue)';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
            end;
        }
        field(5138674; Picture; BLOB)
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
        key(Key2; Sequence)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        ColorFunctions_GC: Codeunit "BET FN Colour Functions FN";

    procedure ValidateColour(Color_P: Integer)
    // var
    //     OutStream_L: OutStream;
    //     Width_L: Integer;
    //     Height_L: Integer;
    begin
        // beterna KWE 12.10.21 disabled ...
        // Clear(Picture);
        // Picture.CreateOutStream(OutStream_L);
        // Width_L := 40;
        // Height_L := 25;
        // ColorFunctions_GC.CreateImageFromColor(Color_P, Width_L, Height_L, OutStream_L);
        // ... beterna KWE 12.10.21 disabled
    end;
}

