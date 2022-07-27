/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
table 5232605 "BET FN Intercompany Setup"
{
    // BEDAV THK 28.02.17 - Feld 11

    Caption = 'IC Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(7; "Post Whse. Receipts"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Whse. Receipts';
        }
        field(8; "Post Purchase Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Purchase Invoice';
        }
        field(9; "Allow SalesInv no prev. Shipm."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow SalesInv no prev. Shipm.';
        }
        field(10; "Allow SalesCM no prev. RetRec"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow SalesCM no prev. RetRec';
        }
        field(11; "Post Purchase Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Purchase Credit Memo';
            Description = 'BEDAV THK 28.02.17';
        }
        field(12; "Use Fashion IC"; Boolean)
        {
            Caption = 'Use Fashion IC';
            DataClassification = CustomerContent;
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

