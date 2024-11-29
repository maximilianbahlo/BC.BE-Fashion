/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138731 "BET FN Status Colours"
{
    // beterna KWE 25.04.19 - Code-Isolierung: .NET Codeunit entfernt und durch ColorFunctions_GC ersetzt

    Caption = 'Status Colours';
    DrillDownPageId = "BET FN Status Colours";
    LookupPageId = "BET FN Status Colours";
    DataClassification = CustomerContent;

    fields
    {
        field(10; Status; Option)
        {
            NotBlank = true;
            OptionCaption = 'Not used,Open,Finished,Delayed,Canceled';
            OptionMembers = "Not used",Open,Finished,Delayed,Canceled;
            ToolTip = 'Specifies the Status.';
        }
        field(20; Picture; Blob)
        {
            Caption = 'Picture';
            Subtype = Bitmap;
            ObsoleteState = Pending;
            ObsoleteReason = '#20573 - Pending removal - field will be replaced with field Picture (Media).';
            ObsoleteTag = '22.0';
            ToolTip = 'Specifies the Picture.';
        }
        field(21; "RGB Value"; Integer)
        {
            Caption = 'RGB Value';
            ToolTip = 'Specifies the RGB-Value.';
            trigger OnValidate()
            begin
                ValidateColorRGB("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(22; "RGB Value (Red)"; Integer)
        {
            Caption = 'RGB Value (Red)';
            ToolTip = 'Specifies the RGB-Value (Red).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColorRGB("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(23; "RGB Value (Green)"; Integer)
        {
            Caption = 'RGB Value (Green)';
            ToolTip = 'Specifies the RGB-Value (Green).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColorRGB("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(24; "RGB Value (Blue)"; Integer)
        {
            Caption = 'RGB Value (Blue)';
            ToolTip = 'Specifies the RGB-Value (Blue).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColorRGB("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(25; "Picture (Media)"; Media)
        {
            ToolTip = 'Specifies the Picture.';
        }
    }

    keys
    {
        key(Key1; Status)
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
    /// <param name="Red">Integer.</param>
    /// <param name="Green">Integer.</param>
    /// <param name="Blue">Integer).', '22.0'.</param>
    /// <returns>Return value of type ].</returns>
    [Obsolete('#20573 - Pending removal - procedure will be replaced with ValidateColorRGB(Red: Integer; Green: Integer; Blue: Integer).', '22.0')]
    procedure ValidateColour(Color_P: Integer)
    // var
    //     OutStream_L: OutStream;
    //     Width_L: Integer;
    //     Height_L: Integer;
    begin
        // beterna KWE 12.10.21 disabled ...
        // Clear(Picture);
        // Picture.CreateOutStream(OutStream_L);
        // Width_L := 10;
        // Height_L := 10;
        // ColorFunctions_GC.CreateImageFromColor(Color_P, Width_L, Height_L, OutStream_L);
        // ... beterna KWE 12.10.21 disabled
    end;

    local procedure ValidateColorRGB(Red: Integer; Green: Integer; Blue: Integer)
    var
        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
    begin
        BETFNColourFunctionsFN.ImportColourImageToStatusColours(Red, Green, Blue, Rec);
    end;
}

