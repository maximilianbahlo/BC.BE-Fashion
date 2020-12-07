/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
table 5079273 "BET FN Redistribution Variant"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Redistribution Variant';
    DataCaptionFields = "Document No.", "Item No.";
    DrillDownPageID = "BET FN Redistribution Variant";
    LookupPageID = "BET FN Redistribution Variant";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code;
        }
        field(4; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(6; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(7; Inventory; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item No." = FIELD("Item No."),
                                                                                "BET FN Colour" = FIELD(Colour),
                                                                                "BET FN Size Run" = FIELD("Size Run"),
                                                                                "BET FN Size" = FIELD(Size)));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 1;
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Sales (Quantity)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = - Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                                 "Item No." = FIELD("Item No."),
                                                                                 "BET FN Colour" = FIELD(Colour),
                                                                                 "BET FN Size Run" = FIELD("Size Run"),
                                                                                 "BET FN Size" = FIELD(Size)));
            Caption = 'Sales (Quantity)';
            DecimalPlaces = 0 : 1;
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Redistribution (Quantity)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Redistribution From To"."Redistribution (Quantity)" WHERE("Item No." = FIELD("Item No."),
                                                                                          Colour = FIELD(Colour),
                                                                                          "Size Run" = FIELD("Size Run"),
                                                                                          Size = FIELD(Size)));
            Caption = 'Redistribution (Quantity)';
            DecimalPlaces = 0 : 1;
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", Colour, "Size Run", Size)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

