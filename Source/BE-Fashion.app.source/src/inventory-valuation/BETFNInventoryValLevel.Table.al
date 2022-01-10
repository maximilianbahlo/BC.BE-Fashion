/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
table 5594082 "BET FN Inventory Val. Level"
{
    // version FN,LB

    Caption = 'Inventory Valuation Level';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Level; Integer)
        {
            Caption = 'Level';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(3; "Depreciation Pctg"; Decimal)
        {
            Caption = 'Depreciation %';
            DataClassification = CustomerContent;
            MaxValue = 100;
            MinValue = 0;
        }
    }

    keys
    {
        key(Key1; Level)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

