/// <summary>
/// [production]
/// Modules: 
/// </summary>
table 5138662 "BET FN Prod BOM Colour Mtx"
{
    // BEDAV LT 24.03.15 Field 12
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Production BOM Colour Matrix';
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
        field(6; "Model Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Model No."));
        }
        field(10; "Ingredient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient No.';
            TableRelation = Item;
        }
        field(11; "Ingredient Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Ingredient No."));
        }
        field(12; "Ingredient No. 2"; Code[20])
        {

            CalcFormula = lookup(Item."No. 2" where("No." = field("Ingredient No.")));
            Caption = 'Ingredient No. 2';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Item;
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
        key(Key3; "Production BOM No.", "Model No.", "Model Colour")
        {
        }
    }

    fieldgroups
    {
    }
}

