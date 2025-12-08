/// <summary>
/// [stock-value]
/// Modules: 
/// </summary>
table 5232589 "BET FN Stock Value Entry"
{
    //   Field 21 Equation Location Code angelegt

    Caption = 'Stock Value Entry';
    DrillDownPageId = "BET FN Stock Value Entries";
    LookupPageId = "BET FN Stock Value Entries";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Item Ledger Entry" = r;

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
                ItemLedgerEntry_LT.Get("Item Ledger Entry No.");
                "Sales Stock Value" := "Valuation Price" * "Valued Quantity";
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
            Caption = 'Price Correction';
            ToolTip = 'Specifies if entry have price correction.';
        }
        field(30; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(31; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(32; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(33; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by GTIN Code, switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(34; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(40; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
            ObsoleteTag = '27.0';
        }
        field(5079202; "Ident Numbers Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
        }
        field(41; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
        }
        field(42; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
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
            IncludedFields = "Valued Quantity", "Sales Stock Value", "Reduction (Expected)", "Reduction (Actual)";
        }
        key(Key3; "Item No.", "Location Code", "Variant Code")
        {
            IncludedFields = "Reduction (Expected)", "Sales Stock Value", "Reduction (Actual)";
        }
        key(Key4; "Document No.")
        {
        }

    }

    fieldgroups
    {
    }
}

