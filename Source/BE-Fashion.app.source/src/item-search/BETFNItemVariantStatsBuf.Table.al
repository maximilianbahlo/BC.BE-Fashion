/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
table 5407523 "BET FN Item Variant Stats Buf"
{
    // BEDAV USC 17.07.14

    Caption = 'Item Variants';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(4; "Temp. Quantity"; Decimal)
        {
            Caption = 'Temp. Quantity';
        }
        field(10; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Variant Code", "Location Code")
        {
            Clustered = true;
            MaintainSiftIndex = false;
            SumIndexFields = "Temp. Quantity";
        }
    }

    fieldgroups
    {
    }
}

