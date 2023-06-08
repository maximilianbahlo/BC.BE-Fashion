/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138731 "BET FN Status Colours"
{
    // beterna KWE 25.04.19 - Code-Isolierung: .NET Codeunit entfernt und durch ColorFunctions_GC ersetzt

    Caption = 'Status Colours';
    DrillDownPageID = "BET FN Status Colours";
    LookupPageID = "BET FN Status Colours";
    DataClassification = CustomerContent;

    fields
    {
        field(10; Status; Option)
        {
            DataClassification = CustomerContent;
            NotBlank = true;
            OptionCaption = 'Not used,Open,Finished,Delayed,Canceled';
            OptionMembers = "Not used",Open,Finished,Delayed,Canceled;
        }
        field(20; Picture; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            SubType = Bitmap;
            ObsoleteState = Pending;
            ObsoleteReason = '#20573 - Pending removal - field will be replaced with field Picture (Media).';
            ObsoleteTag = '22.0';
        }
        field(21; "RGB Value"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value';

            trigger OnValidate()
            begin
                ValidateColorRGB("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(22; "RGB Value (Red)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Red)';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColorRGB("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(23; "RGB Value (Green)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Green)';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColorRGB("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(24; "RGB Value (Blue)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Blue)';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColorRGB("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(25; "Picture (Media)"; Media)
        {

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

