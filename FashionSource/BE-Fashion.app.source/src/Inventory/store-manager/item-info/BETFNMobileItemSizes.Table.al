/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
table 5079316 "BET FN Mobile Item Sizes"
{
    DataClassification = CustomerContent;
    TableType = Temporary;
    Caption = 'Sizes';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
        }
        field(2; "Size Run Code"; Code[10])
        {
            ToolTip = 'Specifies the value of the Size Run Code field.';
        }
        field(3; "Size Code"; Code[10])
        {
            ToolTip = 'Specifies the value of the Size Code field.';
        }
        field(4; "Unit price"; Decimal)
        {
            ToolTip = 'Specifies the value of the Unit Price field.';
        }
        field(5; Inventory; Decimal)
        {
            ToolTip = 'Specifies the value of the Inventory field.';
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