/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079218 "BET FN Statistic Colour"
{
    // beterna DAN 17.11.17 RGB-Werte für Farbkästchen bei Kreditorfarben = interne Farbe
    // beterna KWE 25.04.19 - Code-Isolierung: .NET Codeunit entfernt und durch ColorFunctions_GC ersetzt

    Caption = 'Statistic Colour';
    DrillDownPageId = "BET FN Statistic Colours";
    LookupPageId = "BET FN Statistic Colours";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(5138670; "RGB Value"; Integer)
        {
            Caption = 'RGB Value';
            Description = 'PDM';
            ToolTip = 'Specifies the RGB-Value.';
            trigger OnValidate()
            begin
                ValidateColour("RGB Value");
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(5138671; "RGB Value (Red)"; Integer)
        {
            Caption = 'RGB Value (Red)';
            Description = 'PDM';
            ToolTip = 'Specifies the RGB-Value (Red).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(5138672; "RGB Value (Green)"; Integer)
        {
            Caption = 'RGB Value (Green)';
            Description = 'PDM';
            ToolTip = 'Specifies the RGB-Value (Green).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(5138673; "RGB Value (Blue)"; Integer)
        {
            Caption = 'RGB Value (Blue)';
            Description = 'PDM';
            ToolTip = 'Specifies the RGB-Value (Blue).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(5138674; Picture; Blob)
        {
            Caption = 'Picture';
            Subtype = Bitmap;
            ToolTip = 'Specifies the Picture.';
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

    /// <summary>
    /// ValidateColour.
    /// </summary>
    /// <param name="Color_P">Integer.</param>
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

