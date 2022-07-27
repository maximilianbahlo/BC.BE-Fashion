/// <summary>
/// [production]
/// Modules: 
/// </summary>
table 5138663 "BET FN Prod BOM Size Mtx"
{
    Caption = 'Production BOM Size Matrix';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Production BOM No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Production BOM No.';
            TableRelation = "Production BOM Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(5; "Model No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No.';
            TableRelation = Item;
        }
        field(6; "Model Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Model No."));
        }
        field(7; "Model Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Model Size Run"));
        }
        field(10; "Ingredient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient No.';
            TableRelation = Item;
        }
        field(11; "Ingredient Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Ingredient No."));
        }
        field(12; "Ingredient Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Ingredient Size Run"));
        }
        field(50; "Prod. BOM Line No. Base"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Prod. BOM Line No. Base';
        }
    }

    keys
    {
        key(Key1; "Production BOM No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Production BOM No.", "Prod. BOM Line No. Base")
        {
        }
        key(Key3; "Production BOM No.", "Model No.")
        {
        }
        key(Key4; "Production BOM No.", "Model No.", "Model Size Run", "Model Size")
        {
        }
    }

    fieldgroups
    {
    }
}

