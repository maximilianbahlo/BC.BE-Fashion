table 5232605 "IC Setup"
{
    // BEDAV THK 28.02.17 - Feld 11

    Caption = 'IC Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(7; "Post Whse. Receipts"; Boolean)
        {
            Caption = 'Post Whse. Receipts';
        }
        field(8; "Post Purchase Invoice"; Boolean)
        {
            Caption = 'Post Purchase Invoice';
        }
        field(9; "Allow SalesInv no prev. Shipm."; Boolean)
        {
            Caption = 'Allow SalesInv no prev. Shipm.';
        }
        field(10; "Allow SalesCM no prev. RetRec"; Boolean)
        {
            Caption = 'Allow SalesCM no prev. RetRec';
        }
        field(11; "Post Purchase Credit Memo"; Boolean)
        {
            Caption = 'Post Purchase Credit Memo';
            Description = 'BEDAV THK 28.02.17';
        }
        field(12; "Use Fashion IC"; Boolean)
        {
            Caption = 'Use Fashion IC';
            DataClassification = ToBeClassified;
            Description = 'beterna SKe 27.06.2019';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

