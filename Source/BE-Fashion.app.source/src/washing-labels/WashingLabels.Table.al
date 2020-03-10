table 5138713 "Washing Labels"
{
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz
    // beterna KWE 25.04.19 - Code-Isolierung: Picture Text - OnValidate() & .NET entfernt

    Caption = 'Washing Labels';
    DrillDownPageID = "Washing Labels";
    LookupPageID = "Washing Labels";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; "Washing Type"; Option)
        {
            Caption = 'Washing Type';
            OptionCaption = 'Washing,Drying,Ironing,Dry Cleaning,Bleaching,Misc';
            OptionMembers = Washing,Drying,Ironing,"Dry Cleaning",Bleaching,Misc;
        }
        field(4; "Long Text"; Text[250])
        {
            Caption = 'Long Text';
        }
        field(10; Picture; BLOB)
        {
            Caption = 'Washing Label';
            SubType = Bitmap;
        }
        field(100; "Picture Text"; Text[30])
        {
            Caption = 'Picture Text';
        }
        field(101; Fontsize; Integer)
        {
            Caption = 'Fontsize';
        }
        field(102; Width; Integer)
        {
            Caption = 'Width';
        }
        field(103; Height; Integer)
        {
            Caption = 'Height';
        }
        field(104; Sequence; Integer)
        {
            Caption = 'Sequence';
            Description = 'beterna FD 09.03.17';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; Sequence)
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Washing Type", Description)
        {
        }
    }
}

