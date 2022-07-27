/// <summary>
/// [helper]
/// Modules: 
/// </summary>
table 5079401 "BET FN Print Matrix Cntr Ent"
{
    Caption = 'Print Matrix Container Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Document Type"; Enum "BET FN Print Mtx Cnt Doc Typ")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(4; "Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Line No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.", "Document Type", "Document No.", "Document Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

