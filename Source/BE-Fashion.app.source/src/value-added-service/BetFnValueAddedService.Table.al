/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
table 5594070 "BET FN Value Added Service"
{
    // version FN,VAS

    // beterna FD 02.11.2021  - #16223 Value Added Services

    Caption = 'Value Added Service';
    DrillDownPageId = "BET FN Value Added Services";
    LookupPageId = "BET FN Value Added Services";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(3; "Applies-To"; Option)
        {
            Caption = 'Applies-To';
            DataClassification = CustomerContent;
            OptionCaption = 'Document,Position';
            OptionMembers = Document,Position;
        }
        field(4; Sequence; Integer)
        {
            Caption = 'Sequence';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

