/// <summary>
/// [cost-of-bom]
/// Modules: 
/// </summary>
table 5138679 "BET FN Cost Of BOM"
{
    Caption = 'Cost of BOM';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(2; "Prod. BOM"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Prod. BOM';
        }
        field(3; "Attach to Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attach to Line No.';
        }
        field(4; "Model No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No.';
            TableRelation = Item;
        }
        field(5; "Model Variant"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Variant';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Model No."));
        }
        field(6; "Ingredient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient No.';
            TableRelation = Item;
        }
        field(7; "Ingredient Variant"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Variant';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Ingredient No."));
        }
        field(8; Level; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Level';
        }
        field(9; "Ingredient Replenishment Syst"; Enum "Replenishment System")
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Replenishment System';
        }
        field(10; "Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Cost';
        }
        field(11; "BOM Qty Total."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BOM Qty Total.';
        }
        field(12; "Unit Amount"; Decimal)
        {
            DataClassification = CustomerContent;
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

