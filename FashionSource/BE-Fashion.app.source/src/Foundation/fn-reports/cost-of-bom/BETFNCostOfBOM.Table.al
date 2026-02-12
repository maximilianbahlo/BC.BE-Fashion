/// <summary>
/// [cost-of-bom]
/// Modules: 
/// </summary>
table 5138679 "BET FN Cost Of BOM"
{
    Caption = 'Cost of BOM';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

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
            TableRelation = "Item Variant".Code where("Item No." = field("Model No."));
        }
        field(6; "Ingredient No."; Code[20])
        {
            Caption = 'Ingredient No.';
            TableRelation = Item;
        }
        field(7; "Ingredient Variant"; Code[10])
        {
            Caption = 'Ingredient Variant';
            TableRelation = "Item Variant".Code where("Item No." = field("Ingredient No."));
        }
        field(8; Level; Integer)
        {
            Caption = 'Level';
        }
        field(9; "Ingredient Replenishment Syst"; Enum "Replenishment System")
        {
            Caption = 'Ingredient Replenishment System';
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

