/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
table 5079275 "BET FN Redistribution From To"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Redistribution From To';
    DataCaptionFields = "Document No.";
    DrillDownPageID = "BET FN Redistribution From To";
    LookupPageID = "BET FN Redistribution From To";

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
        field(4; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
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
        field(8; "Redistribution-from Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Redistribution-from Code';
            TableRelation = Location;
        }
        field(9; "Redistribution-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Redistribution-to Code';
        }
        field(10; "Redistribution (Quantity)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Redistribution (Quantity)';
            DecimalPlaces = 0 : 0;
        }
        field(11; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = "Redistribution (Quantity)";
        }
        key(Key2; "Document No.", "Item No.", "Redistribution-from Code", "Redistribution-to Code", Colour, "Size Run", Size)
        {
            SumIndexFields = "Redistribution (Quantity)";
        }
        key(Key3; "Document No.", "Redistribution-from Code", "Redistribution-to Code", "Item No.", Colour, "Size Run", Size, "Line No.")
        {
            SumIndexFields = "Redistribution (Quantity)";
        }
        key(Key4; "Document No.", "Redistribution-from Code", "Item No.", Colour, "Size Run", Size, "Redistribution-to Code")
        {
            SumIndexFields = "Redistribution (Quantity)";
        }
        key(Key5; "Document No.", "Redistribution-from Code", Size, "Item No.", Colour, "Redistribution-to Code")
        {
            SumIndexFields = "Redistribution (Quantity)";
        }
        key(Key6; "Document No.", "Redistribution-from Code", "Item No.", Size, Colour, "Redistribution-to Code")
        {
            SumIndexFields = "Redistribution (Quantity)";
        }
    }

    fieldgroups
    {
    }
}

