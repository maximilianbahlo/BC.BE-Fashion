table 5079369 "BET FN Post Consumptions"
{
    Caption = 'Post Consumptions';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Purch. Rcpt. No."; Code[20])
        {
            Caption = 'Purch. Rcpt. No.';
        }
        field(2; "Not Needed"; Boolean)
        {
            Caption = 'Not Needed';
        }
        field(3; Posted; Boolean)
        {
            Caption = 'Posted';
        }
        field(4; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
        }
        field(5; "Error Text"; Text[250])
        {
            Caption = 'Error Text';
        }
        field(6; "Created from"; Code[50])
        {
            Caption = 'Created from';
        }
        field(7; "Created at"; DateTime)
        {
            Caption = 'Created at';
        }
        field(8; "Posted at"; DateTime)
        {
            Caption = 'Posted at';
        }
        field(9; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
        }
    }
    keys
    {
        key(PK; "Purch. Rcpt. No.")
        {
            Clustered = true;
        }
    }
}