/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079276 "BET FN Price Mgt Entry"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    Caption = 'Price Management Entry';
    DrillDownPageId = "BET FN Price Mgt Entries";
    LookupPageId = "BET FN Price Mgt Entries";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(3; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
        field(5; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(6; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(7; "Preparing Date"; Date)
        {
            Caption = 'Preparing Date';
            ToolTip = 'Specifies the Preparing Date.';
        }
        field(8; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(9; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
        }
        field(10; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
            ToolTip = 'Specifies the Item Ledger Entry No.';
        }
        field(11; "Curr. Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Curr. Gross Sales Price (LCY)';
            ToolTip = 'Specifies the current Gross Sales Price (LCY).';
        }
        field(12; "New Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'New Gross Sales Price (LCY)';
            ToolTip = 'Specifies the New Gross Sales Price (LCY).';
        }
        field(14; "Remaining Quantity"; Decimal)
        {
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Remaining Quantity.';
        }
        field(15; "New Inventory Sales Value"; Decimal)
        {
            Caption = 'New Inventory Sales Value';
            ToolTip = 'Specifies the sales value of the new inventory.';
        }
        field(16; "Reduction Amount"; Decimal)
        {
            Caption = 'Reduction Amount';
            ToolTip = 'Specifies the Reduction Amount.';
        }
        field(17; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(18; "Equation Location Code"; Code[10])
        {
            Caption = 'Equation Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Equation Location Code.';
        }
        field(19; "Item Ledger Entry Type"; Enum "Item Ledger Entry Type")
        {
            Caption = 'Item Ledger Entry Type';
            ToolTip = 'Specifies the Item Ledger Entry Type.';
        }
        field(20; "Price Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Price Correction';
            ToolTip = 'Specifies if entry have price correction.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

