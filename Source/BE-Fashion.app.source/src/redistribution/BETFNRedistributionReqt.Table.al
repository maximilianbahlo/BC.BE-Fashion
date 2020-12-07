/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
table 5079274 "BET FN Redistribution Reqt"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Redistribution Requirement';
    DataCaptionFields = "Document No.";
    DrillDownPageID = "BET FN Redistribution Reqt";
    LookupPageID = "BET FN Redistribution Reqt";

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
        field(5; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(6; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(7; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(8; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(9; "Central Warehouse"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Central Warehouse';
        }
        field(10; Inventory; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item No." = FIELD("Item No."),
                                                                                "Location Code" = FIELD("Location Code"),
                                                                                "BET FN Colour" = FIELD(Colour),
                                                                                "BET FN Size Run" = FIELD("Size Run"),
                                                                                "BET FN Size" = FIELD(Size)));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Ranking; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking';
        }
        field(12; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
        }
        field(13; Requirement; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Requirement';
            DecimalPlaces = 0 : 3;
        }
        field(14; "Quantity to receive"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Redistribution From To"."Redistribution (Quantity)" WHERE("Item No." = FIELD("Item No."),
                                                                                          "Redistribution-to Code" = FIELD("Location Code"),
                                                                                          Colour = FIELD(Colour),
                                                                                          "Size Run" = FIELD("Size Run"),
                                                                                          Size = FIELD(Size)));
            Caption = 'Quantity to receive';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Quantity to give away"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Redistribution From To"."Redistribution (Quantity)" WHERE("Item No." = FIELD("Item No."),
                                                                                          "Redistribution-from Code" = FIELD("Location Code"),
                                                                                          Colour = FIELD(Colour),
                                                                                          "Size Run" = FIELD("Size Run"),
                                                                                          Size = FIELD(Size)));
            Caption = 'Quantity to give away';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "Sales (Quantity)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = - Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item No." = FIELD("Item No."),
                                                                                 "Item Ledger Entry Type" = CONST(Sale),
                                                                                 "Location Code" = FIELD("Location Code"),
                                                                                 "BET FN Colour" = FIELD(Colour),
                                                                                 "BET FN Size Run" = FIELD("Size Run"),
                                                                                 "BET FN Size" = FIELD(Size)));
            Caption = 'Sales (Quantity)';
            DecimalPlaces = 0 : 1;
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "Sales (Total)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = - Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item No." = FIELD("Item No."),
                                                                                 "Item Ledger Entry Type" = CONST(Sale),
                                                                                 "Location Code" = FIELD("Location Code")));
            Caption = 'Sales (Total)';
            DecimalPlaces = 0 : 1;
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", Colour, "Size Run", Size, "Location Code")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Item No.", Colour, "Size Run", Size, Ranking)
        {
        }
    }

    fieldgroups
    {
    }
}

