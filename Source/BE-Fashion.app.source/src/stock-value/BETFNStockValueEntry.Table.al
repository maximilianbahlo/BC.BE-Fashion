/// <summary>
/// [stock-value]
/// Modules: 
/// </summary>
table 5232589 "BET FN Stock Value Entry"
{
    // BEDAV USC
    // BEDAV TK 25.01.2013 Ausgleichslagerort für BI
    //   Field 21 Equation Location Code angelegt
    // BEDAV USC 03.06.13 Document No. und Key eingebaut
    // BEDAV TK 21.06.13 Feld "Reduction Qty." angelegt
    // BEDAV SF 22.04.15 new fields 30..33
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna MTH 15.02.17 Felder 40..42

    Caption = 'Stock Value Entry';
    DrillDownPageId = "BET FN Stock Value Entries";
    LookupPageId = "BET FN Stock Value Entries";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(2; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(6; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
        field(10; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
            ToolTip = 'Specifies the Item Ledger Entry No.';
        }
        field(11; "Item Ledger Entry Type"; Enum "Item Ledger Entry Type")
        {
            Caption = 'Item Ledger Entry Type';
            ToolTip = 'Specifies the Item Ledger Entry Type.';
        }
        field(12; "Stock Value Entry Type"; Option)
        {
            Caption = 'Stock Value Entry Type';
            OptionCaption = 'Stock Value,Reduction';
            OptionMembers = "Stock Value",Reduction;
            ToolTip = 'Specifies the Stock Value Entry Type.';
        }
        field(13; "Valued Quantity"; Decimal)
        {
            Caption = 'Valued Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Valued Quantity.';
        }
        field(14; "Valuation Price"; Decimal)
        {
            Caption = 'Valuation Price';
            ToolTip = 'Specifies the Valuation Price.';
            trigger OnValidate()
            var
                ItemLedgerEntry_LT: Record "Item Ledger Entry";
            begin

                /*zum Test wieder einkommentieren*/
                ItemLedgerEntry_LT.Get("Item Ledger Entry No.");
                "Sales Stock Value" := "Valuation Price" * "Valued Quantity";
                //AdjustStockValueEntries_LC.FindAppliedEntriesToAdjust(ItemLedgerEntry_LT,"Valuation Price","Reduction (Expected)"); //test

            end;
        }
        field(15; "Sales Stock Value"; Decimal)
        {
            Caption = 'Sales Stock Value';
            ToolTip = 'Specifies the Sales Stock Value.';
        }
        field(16; "Reduction (Expected)"; Decimal)
        {
            Caption = 'Reduction (Expected)';
            ToolTip = 'Specifies the expected Reduction.';
        }
        field(17; "Reduction (Actual)"; Decimal)
        {
            Caption = 'Reduction (Actual)';
            ToolTip = 'Specifies the actual Reduction.';
        }
        field(18; Expected; Boolean)
        {
            Caption = 'Expected';
            ToolTip = 'Specifies if the entry is expected.';
        }
        field(19; Positive; Boolean)
        {
            Caption = 'Positive';
            ToolTip = 'Specifies if the entry is positive.';
        }
        field(20; Adjustment; Boolean)
        {
            Caption = 'Adjustment';
            ToolTip = 'Specifies if the entry is an adjustment.';
        }
        field(21; "Equation Location Code"; Code[10])
        {
            Caption = 'Equation Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Equation Location Code.';
        }
        field(22; "Reduction Quantity"; Decimal)
        {
            Caption = 'Reduction Quantity';
            ToolTip = 'Specifies the Reduction Quantity.';
        }
        field(23; "Price Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Price Correction';
            ToolTip = 'Specifies if entry have price correction.';
        }
        field(30; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            Description = 'BEDAV SF 23.04.15';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(31; Size; Code[10])
        {
            Caption = 'Size Code';
            Description = 'BEDAV SF 23.04.15';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(32; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV SF 23.04.15, BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(33; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            Description = 'BEDAV SF 23.04.15';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
        }
        field(40; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            Description = 'beterna MTH 15.02.17';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(41; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            Description = 'beterna MTH 15.02.17';
        }
        field(42; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            Description = 'beterna MTH 15.02.17';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item Ledger Entry No.", Adjustment, "Posting Date")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "Valued Quantity", "Sales Stock Value", "Reduction (Expected)", "Reduction (Actual)";
        }
        key(Key3; "Item No.", "Location Code", "Variant Code")
        {
            IncludedFields = "Reduction (Expected)", "Sales Stock Value", "Reduction (Actual)";
        }
        key(Key4; "Document No.")
        {
            MaintainSiftIndex = false;
        }

    }

    fieldgroups
    {
    }
}

