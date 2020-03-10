table 5138679 "Cost of BOM"
{
    Caption = 'Cost of BOM';

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(2; "Prod. BOM"; Code[20])
        {
            Caption = 'Prod. BOM';
        }
        field(3; "Attach to Line No."; Integer)
        {
            Caption = 'Attach to Line No.';
        }
        field(4; "Model No."; Code[20])
        {
            Caption = 'Model No.';
            TableRelation = Item;
        }
        field(5; "Model Variant"; Code[10])
        {
            Caption = 'Model Variant';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Model No."));
        }
        field(6; "Ingredient No."; Code[20])
        {
            Caption = 'Ingredient No.';
            TableRelation = Item;
        }
        field(7; "Ingredient Variant"; Code[10])
        {
            Caption = 'Ingredient Variant';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Ingredient No."));
        }
        field(8; Level; Integer)
        {
            Caption = 'Level';
        }
        field(9; "Ingredient Replenishment Syst"; Option)
        {
            Caption = 'Ingredient Replenishment System';
            OptionCaption = 'Purchase,Prod. Order, ';
            OptionMembers = Purchase,"Prod. Order"," ";
        }
        field(10; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
        }
        field(11; "BOM Qty Total."; Decimal)
        {
            Caption = 'BOM Qty Total.';
        }
        field(12; "Unit Amount"; Decimal)
        {
            Caption = 'Unit Amount';
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }
        key(Key2; Level)
        {
        }
    }

    fieldgroups
    {
    }
}

