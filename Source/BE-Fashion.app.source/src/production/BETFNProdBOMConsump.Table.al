/// <summary>
/// [production]
/// Modules: 
/// </summary>
table 5138665 "BET FN Prod BOM Consump"
{
    // BEDAV LT 24.03.15 Field 14
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Production BOM Consumption';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Production BOM No."; Code[20])
        {
            Caption = 'Production BOM No.';
            TableRelation = "Production BOM Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(5; "Model No."; Code[20])
        {
            Caption = 'Model No.';
            TableRelation = Item;
        }
        field(6; "Model Size Run"; Code[10])
        {
            Caption = 'Model Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Model No."));
        }
        field(7; "Model Size"; Code[10])
        {
            Caption = 'Model Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Model Size Run"));
        }
        field(8; "Model Colour"; Code[35])
        {
            Caption = 'Model Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Model No."));
        }
        field(10; "Ingredient No."; Code[20])
        {
            Caption = 'Ingredient No.';
            TableRelation = Item;
        }
        field(11; "Ingredient Size Run"; Code[10])
        {
            Caption = 'Ingredient Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Ingredient No."));
        }
        field(12; "Ingredient Size"; Code[10])
        {
            Caption = 'Ingredient Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Ingredient Size Run"));
        }
        field(13; "Ingredient Colour"; Code[35])
        {
            Caption = 'Ingredient Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Ingredient No."));
        }
        field(14; "Ingredient No. 2"; Code[20])
        {

            CalcFormula = lookup(Item."No. 2" where("No." = field("Ingredient No.")));
            Caption = 'Ingredient No. 2';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Item;
        }
        field(50; "Prod. BOM Line No. Base"; Integer)
        {
            Caption = 'Prod. BOM Line No. Base';
        }
        field(100; Consumption; Decimal)
        {
            Caption = 'Consumption';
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
        key(Key3; "Production BOM No.", "Model No.", "Model Colour")
        {
        }
    }

    fieldgroups
    {
    }
}

