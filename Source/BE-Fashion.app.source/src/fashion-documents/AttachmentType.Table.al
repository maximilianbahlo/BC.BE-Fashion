/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
table 5138719 "Attachment Type"
{

    Caption = 'Attachment Type';
    DrillDownPageID = "Attachment Type";
    LookupPageID = "Attachment Type";

    fields
    {
        field(1; "Code"; Code[10])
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

