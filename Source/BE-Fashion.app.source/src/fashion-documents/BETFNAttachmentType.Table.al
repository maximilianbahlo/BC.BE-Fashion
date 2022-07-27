/// <summary>
/// This table stores the attachment type.
/// 
/// Modules: [fashion-documents]
/// </summary>
table 5138719 "BET FN Attachment Type"
{

    Caption = 'Attachment Type';
    DrillDownPageID = "BET FN Attachment Type";
    LookupPageID = "BET FN Attachment Type";
    DataClassification = CustomerContent;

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