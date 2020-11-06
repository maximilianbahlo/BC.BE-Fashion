/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232684 "Warehouse Entry Ext" extends "Warehouse Entry"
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
        field(5232650; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'FN WHS';
            TableRelation = Item."Vendor Item No.";
        }
        field(5232651; "EAN Code"; Code[20])
        {

            CalcFormula = Lookup (EAN.Code WHERE("Item No." = FIELD("Item No."),
                                                 "Variant Code" = FIELD("Variant Code")));
            Caption = 'EAN Code';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232652; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN WHS';
        }
        field(5232653; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN WHS, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5232654; "Item Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
            Description = 'FN WHS';
        }
        field(5232655; Open; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Offen';
            Description = 'FN WHS';
        }
        field(5232656; Positive; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Positive';
            Description = 'FN WHS';
        }
        field(5232657; "Closed by Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Closed by Entry No.';
            Description = 'FN WHS';
        }
        field(5232658; "Remaining Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
        }
        field(5232659; "Remaining Quantity (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
        }
        field(5232660; "Source Type Name"; Text[30])
        {

            CalcFormula = Lookup (Object.Name WHERE(Type = CONST(Table),
                                                    ID = FIELD("Source Type")));
            Caption = 'Source Type Name';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232661; "To Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'To Location Code';
            Description = 'FN WHS';
            TableRelation = Location;
        }
        field(5232662; "Registering Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Registering Time';
            Description = 'FN WHS';
        }
        field(5232670; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN WHS';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5232671; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN WHS';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5232672; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN WHS BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
    }
}
