/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
table 5594082 "BET FN Inventory Val. Level"
{
    // version FN,LB

    Caption = 'Inventory Valuation Level';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Inventory Val. Levels";
    DrillDownPageId = "BET FN Inventory Val. Levels";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; Level; Integer)
        {
            Caption = 'Level';
            MinValue = 0;
            ToolTip = 'Specifies the Level.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Depreciation Pctg"; Decimal)
        {
            Caption = 'Depreciation %';
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the Depreciation %.';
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

