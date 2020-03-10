table 5138665 "Production BOM Consumption"
{
    // BEDAV LT 24.03.15 Field 14
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Production BOM Consumption';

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
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Model No."));
        }
        field(7; "Model Size"; Code[10])
        {
            Caption = 'Model Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Model Size Run"));
        }
        field(8; "Model Colour"; Code[35])
        {
            Caption = 'Model Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Model No."));
        }
        field(10; "Ingredient No."; Code[20])
        {
            Caption = 'Ingredient No.';
            TableRelation = Item;
        }
        field(11; "Ingredient Size Run"; Code[10])
        {
            Caption = 'Ingredient Size Run';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Ingredient No."));
        }
        field(12; "Ingredient Size"; Code[10])
        {
            Caption = 'Ingredient Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Ingredient Size Run"));
        }
        field(13; "Ingredient Colour"; Code[35])
        {
            Caption = 'Ingredient Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Ingredient No."));
        }
        field(14; "Ingredient No. 2"; Code[20])
        {
            CalcFormula = Lookup (Item."No. 2" WHERE("No." = FIELD("Ingredient No.")));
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

