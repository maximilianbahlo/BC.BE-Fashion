/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232720 "BET FN Picking Prop Qty Buf"
{
    Caption = 'Picking Prop. Qty. Buffer';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(3; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
        }
        field(100; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
    }

    keys
    {
        key(Key1; "Location Code", "Item No.", "Variant Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

