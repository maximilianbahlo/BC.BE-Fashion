/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407709 "BET FN EDI Export Entry"
{
    // beterna TSC 21.08.2017 Zusätzliche Option "Adjustment" Feld "OUT INVRPT Type"
    // beterna USC 01.03.2018 #1074 Code10 => Code20 bei Item Category Code
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna SKe 09.04.2019 Korrektur Captions, Textvariablen.

    Caption = 'EDI Export Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "EDI Export Entry Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Export Entry Type';
            OptionCaption = ' ,OUT SLSRPT,OUT INVRPT';
            OptionMembers = " ","OUT SLSRPT","OUT INVRPT";
        }
        field(3; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(4; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(5; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(6; "Value Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Value Entry No.';
        }
        field(7; "Item Ledger Entry Type"; Enum "Item Ledger Entry Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry Type';
        }
        field(10; "Realized Gross Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Amount';
        }
        field(11; "Realized Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price';
        }
        field(12; "Phys. Inv. Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventurpostennr.';
            TableRelation = "Phys. Inventory Ledger Entry";
        }
        field(14; "Item Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
            Editable = false;
        }
        field(18; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(50; "OUT INVRPT Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT INVRPT Type';
            OptionCaption = ' ,Transfer,Inventory,Adjustment';
            OptionMembers = " ",Transfer,Inventory,Adjustment;
        }
        field(51; "Transfer-from Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Code';
            TableRelation = Location where("Use As In-Transit" = CONST(false));
        }
        field(52; "Transfer-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(53; "OUT INVRPT Document Type"; Code[3])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT INVRPT Document Type';
        }
        field(100; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(101; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(102; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            TableRelation = Item;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(103; EAN; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
        }
        field(110; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
        }
        field(111; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(112; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(114; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Kreditorennr.';
            TableRelation = Vendor;
        }
        field(115; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(116; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(118; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(498; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(499; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(500; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table';
        }
        field(501; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(502; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(503; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(510; "OUT Document Exported"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT Exported';
        }
        field(511; "OUT Document Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT Created';
        }
        field(512; "OUT Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT No.';
            TableRelation = if ("EDI Export Entry Type" = const("OUT SLSRPT")) "BET FN OUT SLSRPT Header"
            else
            if ("EDI Export Entry Type" = const("OUT INVRPT")) "BET FN OUT INVRPT Header";
        }
        field(513; "OUT Document Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT Creation Date';
        }
        field(514; "EDI Export Document Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Export Document Created';
        }
        field(515; "EDI Export Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Export Document No.';
            TableRelation = "BET FN EDI Export Header";
        }
        field(516; Invoiced; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoiced';
        }
        field(517; "Purch. Diff. Order Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Diff. Order Created';
        }
        field(518; "Create Purch. Diff. Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Purch. Diff. Order';
        }
        field(600; "Exp. Direct Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Exp. Direct Unit Cost';
        }
        field(601; "Real. Direct Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Real. Direct Unit Cost';
        }
        field(1000; "Retail Consigment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        field(1001; "VAT Bus. Posting Gr. (Price)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Business Posting Group";
        }
        field(1002; "VAT Prod. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Product Posting Group";
        }
        field(1003; "Cost Amount (Expected)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Cost Amount (Expected)';
        }
        field(1004; "Cost Amount (Actual)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Cost Amount (Actual)';
        }
        field(1005; "Phys. Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventur';
        }
        field(1006; "Purch. Diff. Ord pos. Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Diff. Order positive Entry No.';
            TableRelation = "Item Ledger Entry"."Entry No.";
        }
        field(1007; "Purch. Diff. Ord neg. Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Diff. Order negative Entry No.';
            TableRelation = "Item Ledger Entry"."Entry No.";
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item Ledger Entry No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Phys. Inv. Ledger Entry No.")
        {
        }
        key(Key4; "Vendor No.", "Location Code", "Posting Date", Brand)
        {
            MaintainSIFTIndex = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#27691 Pending removal - will be removed in future updates';
            ObsoleteTag = '23.0';
        }
        key(Key5; "Source No.", "Source Line No.", "Source Type")
        {
            MaintainSIFTIndex = false;
        }
        key(Key6; "Item No.", Brand)
        {
        }
        key(Key7; "OUT Document No.")
        {
            MaintainSIFTIndex = false;
            MaintainSQLIndex = false;
        }
        key(Key8; "Vendor No.", "EDI Export Entry Type", "OUT Document Exported", Invoiced) { }

        key(Key9; "Vendor No.", "Location Code", "Create Purch. Diff. Order", "Posting Date") { }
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