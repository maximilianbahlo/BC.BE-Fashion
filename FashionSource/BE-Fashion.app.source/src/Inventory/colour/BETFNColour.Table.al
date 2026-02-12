/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079215 "BET FN Colour"
{
    // Fashion EKM - neues Feld "Dummy"
    //                    - Key "Main Colour, Code" entfernt
    //                    - Feld 4 "Statistic Colour Code" angelegt
    //                    - neuer Key "Statistic Colour Code, Code"

    Caption = 'Colour';
    DataCaptionFields = "Code";
    DrillDownPageId = "BET FN Colours";
    LookupPageId = "BET FN Colours";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r;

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
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
        }
        field(5; "Transfer To Cash Reg."; Boolean)
        {
            Caption = 'Transfer To Cash Reg.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38220 Pending removal - not needed anymore (29.0)';
            ObsoleteTag = '26.0';
        }
        field(3; Dummy; Boolean)
        {
            Caption = 'Dummy';
            ObsoleteState = Removed;
            ObsoleteReason = '#38220 Pending removal - not needed anymore (29.0)';
            ObsoleteTag = '26.0';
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
            ToolTip = 'Specifies the RGB-Value.';
            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
                "RGB Hex Value" := CopyStr(TypeHelper.IntToHex("RGB Value"), 1, MaxStrLen("RGB Hex Value"));


                ColorFunctions_GC.ImportColourImageToList("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)", Rec)
            end;
        }
        field(5138671; "RGB Value (Red)"; Integer)
        {
            Caption = 'RGB Value (Red)';
            ToolTip = 'Specifies the RGB-Value (Red).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
            end;
        }
        field(5138672; "RGB Value (Green)"; Integer)
        {
            Caption = 'RGB Value (Green)';
            ToolTip = 'Specifies the RGB-Value (Green).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
            end;
        }
        field(5138673; "RGB Value (Blue)"; Integer)
        {
            Caption = 'RGB Value (Blue)';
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
        field(5138675; "RGB Hex Value"; Text[6])
        {
            Caption = 'RGB Hex Value';
            DataClassification = SystemMetadata;
            ToolTip = 'Specifies the RGB HEX-Value.';

            trigger OnValidate()
            begin

                if CurrFieldNo = FieldNo("RGB Hex Value") then begin
                    "RGB Value" := ColorFunctions_GC.HexToInt("RGB Hex Value");
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
                end;
            end;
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
        TypeHelper: Codeunit "Type Helper";

}

