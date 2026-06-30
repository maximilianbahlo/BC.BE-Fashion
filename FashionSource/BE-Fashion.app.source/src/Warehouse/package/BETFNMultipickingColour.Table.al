/// <summary>
/// [package]
/// Modules: 
/// </summary>
table 5407676 "BET FN Multipicking Colour"
{

    Caption = 'Multipicking Colour';
    DataCaptionFields = "Code";
    DrillDownPageId = "BET FN Multipicking Colours";
    LookupPageId = "BET FN Multipicking Colours";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    ObsoleteState = Pending;
    ObsoleteReason = 'AB#48769: Pending removal. Still referenced only by obsolete (Removed) Package Header/Archive fields and upgrade migration code.';
    ObsoleteTag = '28.2';

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(10; Sequence; Integer)
        {
            BlankZero = true;
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
        field(5138670; "RGB Value"; Integer)
        {
            Caption = 'RGB Value';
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
        field(5138674; Picture; Blob)
        {
            Caption = 'Picture';
            Subtype = Bitmap;
            ObsoleteState = Removed;
            ObsoleteTag = '24.4';
            ObsoleteReason = '#33535 Resolve warnings. Will be replaced by field "Picture Media".';
        }
        field(5138675; "Picture Media"; Media)
        {
            Caption = 'Picture Media';
            ToolTip = 'Specifies the Picture.';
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
        // Clear(Picture);
        // Picture.CreateOutStream(OutStream_L);
        // Width_L := 40;
        // Height_L := 25;
        // ColorFunctions_GC.CreateImageFromColor(Color_P, Width_L, Height_L, OutStream_L);
    end;
}

