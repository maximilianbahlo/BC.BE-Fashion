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
            MinValue = 0;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "Depreciation Pctg"; Decimal)
        {
            Caption = 'Depreciation %';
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

