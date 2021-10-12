/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079218 "BET FN Statistic Colour"
{
    // beterna DAN 17.11.17 RGB-Werte für Farbkästchen bei Kreditorfarben = interne Farbe
    // beterna KWE 25.04.19 - Code-Isolierung: .NET Codeunit entfernt und durch ColorFunctions_GC ersetzt

    Caption = 'Statistic Colour';
    DrillDownPageID = "BET FN Statistic Colours";
    LookupPageID = "BET FN Statistic Colours";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5138670; "RGB Value"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value';
            Description = 'PDM';

            trigger OnValidate()
            begin
#if ONPREM
                ValidateColour("RGB Value");
#endif
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(5138671; "RGB Value (Red)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Red)';
            Description = 'PDM';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
#if ONPREM
                ValidateColour("RGB Value");
#endif
            end;
        }
        field(5138672; "RGB Value (Green)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Green)';
            Description = 'PDM';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
#if ONPREM
                ValidateColour("RGB Value");
#endif
            end;
        }
        field(5138673; "RGB Value (Blue)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Blue)';
            Description = 'PDM';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
#if ONPREM
                ValidateColour("RGB Value");
#endif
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
    }

    fieldgroups
    {
    }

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

