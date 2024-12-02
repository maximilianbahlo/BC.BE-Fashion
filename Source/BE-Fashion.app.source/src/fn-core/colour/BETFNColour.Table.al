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
    DrillDownPageId = "BET FN Colours";
    LookupPageId = "BET FN Colours";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[35])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Colour Code.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(4; "Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            Description = 'BEDAV USC 14.10.15';
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
        }
        field(5; "Transfer To Cash Reg."; Boolean)
        {
            Caption = 'Transfer To Cash Reg.';
        }
        field(3; Dummy; Boolean)
        {
            Caption = 'Dummy';
            Description = 'Fashion EKM';
        }
        field(6; "Statistic Colour Description"; Text[50])
        {
            AccessByPermission = tabledata "BET FN Statistic Colour" = R;
            CalcFormula = lookup("BET FN Statistic Colour".Description where(Code = field("Statistic Colour Code")));
            Caption = 'Statistic Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Statistic Colour Description.';
        }
        field(5138670; "RGB Value"; Integer)
        {
            Caption = 'RGB Value';
            Description = 'PDM';
            ToolTip = 'Specifies the RGB-Value.';
            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");

                ColorFunctions_GC.ImportColourImageToList("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)", Rec)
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
            end;
        }
        field(5138674; Picture; Media)
        {
            Caption = 'Picture';
            ToolTip = 'Specifies the Picture.';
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
        fieldgroup(Brick; Code, Description, Picture)
        {
        }
        fieldgroup(DropDown; Code, Description, Picture)
        {
        }
    }
    trigger OnDelete()
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ColourInUseByItemErr: Label 'You cannot delete the colour. It is already used by an item.';
    begin
        // BEDAV USC 15.10.15
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Colour Code", Code);
        if not ColoursAssigned_LT.IsEmpty() then
            Error(ColourInUseByItemErr);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        ColorFunctions_GC: Codeunit "BET FN Colour Functions FN";

}

