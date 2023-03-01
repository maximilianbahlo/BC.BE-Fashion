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
            DataClassification = CustomerContent;
        }
        field(2; "Size Run Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Size Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Unit price"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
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