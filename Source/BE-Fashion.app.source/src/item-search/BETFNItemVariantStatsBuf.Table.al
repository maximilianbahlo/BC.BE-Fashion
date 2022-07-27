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
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(3; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(4; "Temp. Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Temp. Quantity';
        }
        field(10; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Variant Code", "Location Code")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
            SumIndexFields = "Temp. Quantity";
        }
    }

    fieldgroups
    {
    }
}

