/// <summary>
/// [nos]
/// Modules: 
/// </summary>
table 5079398 "BET FN NOS Sales Ent To Rplnsh"
{
    // Fashion NOS
    // 
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell

    Caption = 'NOS Default Quantities to Replenish';
    DrillDownPageId = "BET FN NOS Sales Ent To Rplnsh";
    LookupPageId = "BET FN NOS Sales Ent To Rplnsh";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(2; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            ToolTip = 'Specifies the Item Ledger Entry No.';
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(4; "Entry Type"; Enum "Item Ledger Entry Type")
        {
            Caption = 'Entry Type';
            ToolTip = 'Specifies the Entry Type.';
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(6; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(8; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(9; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(11; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(12; "Source Type"; Option)
        {
            Caption = 'Source Type';
            Editable = false;
            OptionCaption = 'Item Ledger Entry,Replenishment';
            OptionMembers = "Item Ledger Entry",Replenishment;
            ToolTip = 'Specifies the Source Type.';
        }
        field(13; "In Replenishment No."; Code[20])
        {
            Caption = 'In Replenishment No.';
            TableRelation = "BET FN Replenishment Header";
            ToolTip = 'Specifies the In Replenishment No.';
        }
        field(14; "In Replenishment Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'In Replenishment Lineno.';
            ToolTip = 'Specifies the In Replenishment Line No.';
        }
        field(15; "From Replenishment No."; Code[20])
        {
            Caption = 'From Replenishment No.';
            TableRelation = "BET FN Replenishment Header";
            ToolTip = 'Specifies the From Replenishment No.';
        }
        field(16; "From Replenishment Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'From Replenishment Lineno.';
            ToolTip = 'Specifies the From Replenishment Line No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Posting Date", "Location Code", "Item No.", Colour)
        {
        }
        key(Key3; "Item No.")
        {
        }
        key(Key4; "In Replenishment No.", "In Replenishment Line No.")
        {
        }
        key(Key5; "Source Type", "Item No.", "Variant Code", "Location Code")
        {
        }
        key(Key6; "Item Ledger Entry No.")
        {
        }
    }

    fieldgroups
    {
    }
}

