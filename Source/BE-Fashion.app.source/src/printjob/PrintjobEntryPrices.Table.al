table 5079323 "Printjob Entry Prices"
{
    // BEDAV USC 06.08.14

    Caption = 'Printjob Entry Prices';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(3; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(10; "Gross Sales Price"; Decimal)
        {
            Caption = 'Gross Sales Price';
        }
        field(11; "Label Price"; Decimal)
        {
            Caption = 'Label Price';
        }
    }

    keys
    {
        key(Key1; "Document No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

