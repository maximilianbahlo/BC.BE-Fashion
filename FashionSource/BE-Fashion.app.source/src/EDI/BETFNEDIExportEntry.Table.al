/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407709 "BET FN EDI Export Entry"
{

    Caption = 'EDI Export Entry';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN OUT SLSRPT Entries";
    DrillDownPageId = "BET FN OUT SLSRPT Entries";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(2; "EDI Export Entry Type"; Enum "BET FN EDI Export Entry Type")
        {
            Caption = 'EDI Export Entry Type';
            ToolTip = 'Specifies the Export Entry Type.';
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(6; "Value Entry No."; Integer)
        {
            Caption = 'Value Entry No.';
            ToolTip = 'Specifies the Value Entry No.';
        }
        field(7; "Item Ledger Entry Type"; Enum "Item Ledger Entry Type")
        {
            Caption = 'Item Ledger Entry Type';
        }
        field(10; "Realized Gross Sales Amount"; Decimal)
        {
            Caption = 'Realized Gross Sales Amount';
            ToolTip = 'Specifies the Realized Gross Sales Amount.';
        }
        field(11; "Realized Gross Sales Price"; Decimal)
        {
            Caption = 'Realized Gross Sales Price';
            ToolTip = 'Specifies the Realized Gross Sales Price.';
        }
        field(12; "Phys. Inv. Ledger Entry No."; Integer)
        {
            Caption = 'Inventurpostennr.';
            TableRelation = "Phys. Inventory Ledger Entry";
        }
        field(14; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            Editable = false;
            ToolTip = 'Specifies the Item Ledger Entry No.';
        }
        field(18; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(50; "OUT INVRPT Type"; Enum "BET FN EDI OUT INVRPT Type")
        {
            Caption = 'OUT INVRPT Type';
            ToolTip = 'Specifies the OUT INVRPT Type.';
        }
        field(51; "Transfer-from Code"; Code[10])
        {
            Caption = 'Transfer-from Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Transfer-from Code.';
        }
        field(52; "Transfer-to Code"; Code[10])
        {
            Caption = 'Transfer-to Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Transfer-to Code.';
        }
        field(53; "OUT INVRPT Document Type"; Code[3])
        {
            Caption = 'OUT INVRPT Document Type';
            ToolTip = 'Specifies the OUT INVRPT Document Type.';
        }
        field(100; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(101; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(102; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            TableRelation = Item;
            ValidateTableRelation = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29271 Removed - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(103; EAN; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ToolTip = 'Specifies the EAN.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: Replaced by GTIN. Move to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(104; GTIN; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the GTIN.';
        }
        field(110; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(111; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(112; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(114; "Vendor No."; Code[20])
        {
            Caption = 'Kreditorennr.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(115; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(116; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            ObsoleteState = Pending;
            ObsoleteReason = '#37433 - is nowhere used and will be removed in future updates';
            ObsoleteTag = '26.1';
        }
        field(118; Brand; Code[10])
        {
            Caption = 'Brand Code';
        }
        field(119; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(498; "Source No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(499; "Source Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(500; "Source Type"; Integer)
        {
            Caption = 'Source Table';
            ToolTip = 'Specifies the Source Type.';
        }
        field(501; Division; Code[10])
        {
            Caption = 'Divison Code';
            Editable = false;
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division.';
        }
        field(502; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
            ToolTip = 'Specifies the Main Waregroup.';
        }
        field(503; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(510; "OUT Document Exported"; Boolean)
        {
            Caption = 'OUT SLSRPT Exported';
            ToolTip = 'Specifies if OUT-Document is exported.';
        }
        field(511; "OUT Document Created"; Boolean)
        {
            Caption = 'OUT SLSRPT Created';
            ToolTip = 'Specifies if OUT-Document is created.';
        }
        field(512; "OUT Document No."; Code[20])
        {
            Caption = 'OUT SLSRPT No.';
            TableRelation = if ("EDI Export Entry Type" = const("OUT SLSRPT")) "BET FN OUT SLSRPT Header"
            else
            if ("EDI Export Entry Type" = const("OUT INVRPT")) "BET FN OUT INVRPT Header";
            ToolTip = 'Specifies the OUT Document No.';
        }
        field(513; "OUT Document Creation Date"; Date)
        {
            Caption = 'OUT SLSRPT Creation Date';
            ToolTip = 'Specifies the OUT-Document Creation Date.';
        }
        field(514; "EDI Export Document Created"; Boolean)
        {
            Caption = 'EDI Export Document Created';
            ToolTip = 'Specifies the EDI Export Document Created.';
        }
        field(515; "EDI Export Document No."; Code[20])
        {
            Caption = 'EDI Export Document No.';
            TableRelation = "BET FN EDI Export Header";
            ToolTip = 'Specifies the EDI Export Document No.';
        }
        field(516; Invoiced; Boolean)
        {
            Caption = 'Invoiced';
            ToolTip = 'Specifies if entry is invoiced.';
        }
        field(517; "Purch. Diff. Order Created"; Boolean)
        {
            Caption = 'Purch. Diff. Order Created';
            ToolTip = 'Specifies if a purchase order has been created for the differences.';
        }
        field(518; "Create Purch. Diff. Order"; Boolean)
        {
            Caption = 'Create Purch. Diff. Order';
            ToolTip = 'Specifies if a Purchase Order for differences should be created.';
        }
        field(600; "Exp. Direct Unit Cost"; Decimal)
        {
            Caption = 'Exp. Direct Unit Cost';
            ToolTip = 'Specifies the Exp. Direct Unit Cost.';
        }
        field(601; "Real. Direct Unit Cost"; Decimal)
        {
            Caption = 'Real. Direct Unit Cost';
            ToolTip = 'Specifies the Real. Direct Unit Cost.';
        }
        field(1000; "Retail Consigment Type"; Enum "BET FN Retail Consignment Type")
        {
            Caption = 'Retail Consignment Type';
            ToolTip = 'Specifies the Retail Consignment Type.';
        }
        field(1001; "VAT Bus. Posting Gr. (Price)"; Code[20])
        {
            Caption = 'VAT Bus. Posting Gr. (Price)';
            TableRelation = "VAT Business Posting Group";
        }
        field(1002; "VAT Prod. Posting Group"; Code[20])
        {
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
        }
        field(1003; "Cost Amount (Expected)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost Amount (Expected)';
            ToolTip = 'Specifies the Cost Amount (Expected).';
        }
        field(1004; "Cost Amount (Actual)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost Amount (Actual)';
            ToolTip = 'Specifies the Cost Amount (Actual).';
        }
        field(1005; "Phys. Inventory"; Boolean)
        {
            Caption = 'Inventur';
        }
        field(1006; "Purch. Diff. Ord pos. Entry No"; Integer)
        {
            Caption = 'Purch. Diff. Order positive Entry No.';
            TableRelation = "Item Ledger Entry"."Entry No.";
            ToolTip = 'Specifies if the Purchase Difference Order comes from a positive Item Ledger Entry';
        }
        field(1007; "Purch. Diff. Ord neg. Entry No"; Integer)
        {
            Caption = 'Purch. Diff. Order negative Entry No.';
            TableRelation = "Item Ledger Entry"."Entry No.";
            ToolTip = 'Specifies if the Purchase Difference Order comes from a negative Item Ledger Entry';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item Ledger Entry No.", "EDI Export Entry Type", "OUT INVRPT Type")
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "Phys. Inv. Ledger Entry No.", "EDI Export Entry Type", "OUT INVRPT Type")
        {
        }
        key(Key4; "Vendor No.", "Location Code", "Posting Date", Brand)
        {
            MaintainSiftIndex = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#27691 Removed - will be removed in future updates';
            ObsoleteTag = '23.0';
        }
        key(Key5; "Source No.", "Source Line No.", "Source Type")
        {
            MaintainSiftIndex = false;
        }
        key(Key6; "Item No.", Brand)
        {
        }
        key(Key7; "OUT Document No.")
        {
            MaintainSiftIndex = false;
            MaintainSqlIndex = false;
        }
        key(Key8; "Vendor No.", "EDI Export Entry Type", "OUT Document Exported", Invoiced) { }

        key(Key9; "Vendor No.", "Location Code", "Create Purch. Diff. Order", "Posting Date") { }

        key(Key10; "Purch. Diff. Ord neg. Entry No", "EDI Export Entry Type")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}