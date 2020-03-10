table 5407523 "Item Variant Statistic Buffer"
{
    // BEDAV USC 17.07.14

    Caption = 'Item Variants';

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
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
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
            MaintainSIFTIndex = false;
            SumIndexFields = "Temp. Quantity";
        }
    }

    fieldgroups
    {
    }
}

