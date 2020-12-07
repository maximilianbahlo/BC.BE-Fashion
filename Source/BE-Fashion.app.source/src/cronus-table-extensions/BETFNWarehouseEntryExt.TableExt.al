/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232684 "BET FN Warehouse Entry Ext" extends "Warehouse Entry"
{
    // Fashion Keys:
    // key(Key12; "Item No.", "Variant Code", "Location Code", "Bin Code")
    // {
    //     SumIndexFields = Quantity;
    // }
    // key(Key14; "Location Code", "Bin Code", "Item No.", "Variant Code", Open)
    // {
    // }

    // Fashion WHS
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV YB 25.11.16 Schlüssel (Location Code,Bin Code,Item No.,Variant Code,Open) angelegt.  (Ticket ID -756)
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    fields
    {
        field(5232650; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'FN WHS';
            TableRelation = Item."Vendor Item No.";
        }
        field(5232651; "BET FN EAN Code"; Code[20])
        {

            CalcFormula = Lookup("BET FN EAN".Code WHERE("Item No." = FIELD("Item No."),
                                                 "Variant Code" = FIELD("Variant Code")));
            Caption = 'EAN Code';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232652; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN WHS';
        }
        field(5232653; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN WHS, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5232654; "BET FN Item Ledger Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
            Description = 'FN WHS';
        }
        field(5232655; "BET FN Open"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Offen';
            Description = 'FN WHS';
        }
        field(5232656; "BET FN Positive"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Positive';
            Description = 'FN WHS';
        }
        field(5232657; "BET FN Closed By Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Closed by Entry No.';
            Description = 'FN WHS';
        }
        field(5232658; "BET FN Remaining Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
        }
        field(5232659; "BET FN Remaining Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
        }
        field(5232660; "BET FN Source Type Name"; Text[30])
        {

            CalcFormula = Lookup(Object.Name WHERE(Type = CONST(Table),
                                                    ID = FIELD("Source Type")));
            Caption = 'Source Type Name';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232661; "BET FN To Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'To Location Code';
            Description = 'FN WHS';
            TableRelation = Location;
        }
        field(5232662; "BET FN Registering Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Registering Time';
            Description = 'FN WHS';
        }
        field(5232670; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN WHS';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5232671; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN WHS';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5232672; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN WHS BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
    }
}
