/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407714 "BET FN EDI Partner Season Conv"
{
    // BEDAV BL 10.03.2016 : erstellt
    // BEDAV BL 05.04.2016 : Color Cycle (Feld 3) entfernt

    Caption = 'EDI Partner Season Conversion';
    DrillDownPageId = "BET FN EDI Partner Seas Convs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(2; "Season Code (int.)"; Code[10])
        {
            Caption = 'Season Code (int.)';
            NotBlank = true;
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season Code (internal).';
        }
        field(4; "EDI Partner Season Code"; Text[30])
        {
            Caption = 'EDI Partner Season Code';
            ToolTip = 'Specifies the EDI Partner Season Code.';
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