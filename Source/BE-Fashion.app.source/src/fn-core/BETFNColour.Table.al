/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079215 "BET FN Colour"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt
    // Fashion EKM - neues Feld "Dummy"
    // BEDAV CLI 30.09.15 Fkt. SynchronizeVendorColours entfernt
    // BEDAV USC 14.10.15 - Feld 3 "Main Colour" entfernt
    //                    - Key "Main Colour, Code" entfernt
    //                    - Feld 4 "Statistic Colour Code" angelegt
    //                    - neuer Key "Statistic Colour Code, Code"
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 25.04.19 - Code-Isolierung: .NET Codeunit entfernt und durch ColorFunctions_GC ersetzt

    Caption = 'Colour';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Colours";
    LookupPageID = "BET FN Colours";

    fields
    {
        field(1; "Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'BEDAV USC 14.10.15';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5; "Transfer To Cash Reg."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer To Cash Reg.';
        }
        field(3; Dummy; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Dummy';
            Description = 'Fashion EKM';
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
        key(Key2; "Statistic Colour Code", "Code")
        {
        }
        key(Key3; Description)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ColourInUseByItemErr: Label 'You cannot delete the colour. It is already used by an item.';
    begin
        // BEDAV USC 15.10.15
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Colour Code", Code);
        if not ColoursAssigned_LT.IsEmpty() then begin
            Error(ColourInUseByItemErr);
        end;
    end;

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

