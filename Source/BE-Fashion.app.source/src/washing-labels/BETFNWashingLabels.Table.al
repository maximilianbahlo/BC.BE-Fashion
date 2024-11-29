/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
table 5138713 "BET FN Washing Labels"
{
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz
    // beterna KWE 25.04.19 - Code-Isolierung: Picture Text - OnValidate() & .NET entfernt

    Caption = 'Washing Labels';
    DrillDownPageId = "BET FN Washing Labels";
    LookupPageId = "BET FN Washing Labels";
    DataClassification = CustomerContent;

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
        field(3; "Washing Type"; Enum "BET FN Washing Type")
        {
            Caption = 'Washing Type';
            ToolTip = 'Specifies the Washing Type.';
        }
        field(4; "Long Text"; Text[250])
        {
            Caption = 'Long Text';
            ToolTip = 'Specifies the Long Text.';
        }
        field(10; Picture; Blob)
        {
            Caption = 'Washing Label';
            Subtype = Bitmap;
            ObsoleteState = Pending;
            ObsoleteReason = '#33566 Resolve washing label warnings. Field will be replaced by "Picture Media"';
            ObsoleteTag = '24.4';
        }
        field(11; "Picture Media"; Media)
        {
            Caption = 'Washing Label';
            ToolTip = 'Specifies the Picture.';
        }
        field(100; "Picture Text"; Text[30])
        {
            Caption = 'Picture Text';
            ToolTip = 'Specifies the Picture Text.';
        }
        field(101; Fontsize; Integer)
        {
            Caption = 'Fontsize';
            ToolTip = 'Specifies the Fontsize.';
        }
        field(102; Width; Integer)
        {
            Caption = 'Width';
            ToolTip = 'Specifies the Width.';
        }
        field(103; Height; Integer)
        {
            Caption = 'Height';
            ToolTip = 'Specifies the Height.';
        }
        field(104; Sequence; Integer)
        {
            Caption = 'Sequence';
            Description = 'beterna FD 09.03.17';
            ToolTip = 'Specifies the Sequence.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; Sequence)
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Washing Type", Description)
        {
        }
    }
}

