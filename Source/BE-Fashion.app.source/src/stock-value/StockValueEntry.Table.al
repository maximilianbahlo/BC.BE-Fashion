table 5232589 "Stock Value Entry"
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
    DrillDownPageID = "Stock Value Entries";
    LookupPageID = "Stock Value Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(5; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(6; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(10; "Item Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(11; "Item Ledger Entry Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry Type';
            OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer,Consumption,Output, ,Assembly Consumption,Assembly Output';
            OptionMembers = Purchase,Sale,"Positive Adjmt.","Negative Adjmt.",Transfer,Consumption,Output," ","Assembly Consumption","Assembly Output";
        }
        field(12; "Stock Value Entry Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Stock Value Entry Type';
            OptionCaption = 'Stock Value,Reduction';
            OptionMembers = "Stock Value",Reduction;
        }
        field(13; "Valued Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Valued Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(14; "Valuation Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Price';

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
            DataClassification = CustomerContent;
            Caption = 'Sales Stock Value';
        }
        field(16; "Reduction (Expected)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction (Expected)';
        }
        field(17; "Reduction (Actual)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction (Actual)';
        }
        field(18; Expected; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected';
        }
        field(19; Positive; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Positive';
        }
        field(20; Adjustment; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Adjustment';
        }
        field(21; "Equation Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Equation Location Code';
            TableRelation = Location;
        }
        field(22; "Reduction Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Quantity';
        }
        field(30; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'BEDAV SF 23.04.15';
            TableRelation = "Size Runs Total";
        }
        field(31; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'BEDAV SF 23.04.15';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(32; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV SF 23.04.15, BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(33; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'BEDAV SF 23.04.15';
            TableRelation = EAN;
            ValidateTableRelation = false;
        }
        field(40; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'beterna MTH 15.02.17';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(41; "Serial No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Serial No.';
            Description = 'beterna MTH 15.02.17';
        }
        field(42; "Lot No."; Code[20])
        {
            DataClassification = CustomerContent;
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
            MaintainSIFTIndex = false;
            SumIndexFields = "Valued Quantity", "Sales Stock Value", "Reduction (Expected)", "Reduction (Actual)";
        }
        key(Key3; "Item No.", "Location Code", "Variant Code", "Sales Stock Value")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Sales Stock Value";
        }
        key(Key4; "Document No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

