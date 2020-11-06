/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407714 "EDI Partner Season Conversion"
{
    // BEDAV BL 10.03.2016 : erstellt
    // BEDAV BL 05.04.2016 : Color Cycle (Feld 3) entfernt

    Caption = 'EDI Partner Season Conversion';
    DrillDownPageID = "EDI Partner Season Conversions";

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "EDI Partner";
        }
        field(2; "Season Code (int.)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code (int.)';
            NotBlank = true;
            TableRelation = Season;
        }
        field(4; "EDI Partner Season Code"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Season Code';
        }
    }

    keys
    {
        key(Key1; "EDI Partner Code", "Season Code (int.)")
        {
            Clustered = true;
        }
        key(Key2; "EDI Partner Season Code")
        {
        }
    }

    fieldgroups
    {
    }
}

