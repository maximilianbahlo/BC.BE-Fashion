table 5079369 "BET FN Post Consumptions"
{
    Caption = 'Post Consumptions';
    DataClassification = CustomerContent;
    
    fields
    {
        field(1; "Purch. Rcpt. No."; Code[20])
        {
            Caption = 'Purch. Rcpt. No.';
            DataClassification = CustomerContent;
        }
        field(2; "Not Needed"; Boolean)
        {
            Caption = 'Not Needed';
            DataClassification = CustomerContent;
        }
        field(3; Posted; Boolean)
        {
            Caption = 'Posted';
            DataClassification = CustomerContent;
        }
        field(4; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            DataClassification = CustomerContent;
        }
        field(5; "Error Text"; Text[250])
        {
            Caption = 'Error Text';
            DataClassification = CustomerContent;
        }
        field(6; "Created from"; Code[50])
        {
            Caption = 'Created from';
            DataClassification = CustomerContent;
        }
        field(7; "Created at"; DateTime)
        {
            Caption = 'Created at';
            DataClassification = CustomerContent;
        }
        field(8; "Posted at"; DateTime)
        {
            Caption = 'Posted at';
            DataClassification = CustomerContent;
        }
        field(9; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            DataClassification = CustomerContent;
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