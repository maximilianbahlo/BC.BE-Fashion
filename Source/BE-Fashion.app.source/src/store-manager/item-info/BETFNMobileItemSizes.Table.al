/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
table 5079316 "BET FN Mobile Item Sizes"
{
    DataClassification = CustomerContent;
    TableType = Temporary;
    Caption = 'Sizes';

    fields
    {
        field(1; "Entry No."; Integer)
        {
        }
        field(2; "Size Run Code"; Code[10])
        {
        }
        field(3; "Size Code"; Code[10])
        {
        }
        field(4; "Unit price"; Decimal)
        {
        }
        field(5; Inventory; Decimal)
        {
        }
        field(6; "Variant Code"; Code[10])
        {
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

}