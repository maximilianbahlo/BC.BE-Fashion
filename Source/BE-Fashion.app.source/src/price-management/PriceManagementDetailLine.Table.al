table 5079253 "Price Management Detail Line"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FL 23.02.17 Tablerelation auf fehlende Tabelle 5079201 in den Feldern 15f entfernt
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Price Management Detail Line';
    DrillDownPageID = "Price Management Detail Lines";
    LookupPageID = "Price Management Detail Lines";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Price Management";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(4; Prepared; Boolean)
        {
            Caption = 'Prepared';
        }
        field(5; "Preparing Date"; Date)
        {
            Caption = 'Preparing Date';
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(13; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(14; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(15; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
        }
        field(16; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(17; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = EAN;
        }
        field(20; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(21; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(22; "Size Code"; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Item No."));
        }
        field(23; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(24; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(25; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = Season;
        }
        field(26; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
        }
        field(27; "Label Price (LCY)"; Decimal)
        {
            Caption = 'Label Price (LCY)';
        }
        field(28; "Curr. Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Curr. Gross Sales Price (LCY)';
        }
        field(30; "Reduction Method"; Option)
        {
            Caption = 'Reduction Method';
            OptionCaption = 'New Gross Sales Price,Reduction %,Reduction Amount';
            OptionMembers = "New Gross Sales Price","Reduction %","Reduction Amount";
        }
        field(31; Value; Decimal)
        {
            Caption = 'Value';
        }
        field(32; "Change Gross Sales Prices"; Boolean)
        {
            Caption = 'Change Gross Sales Prices';
        }
        field(33; "Change Sales Price Table"; Boolean)
        {
            Caption = 'Change Sales Price Table';
        }
        field(34; "Change Item Cards"; Boolean)
        {
            Caption = 'Change Item Cards';
            InitValue = true;
        }
        field(35; "Change Label Prices"; Boolean)
        {
            Caption = 'Change Label Prices';
        }
        field(36; "New Label Price (LCY)"; Decimal)
        {
            Caption = 'New Label Price (LCY)';
        }
        field(37; "Use Rounded Prices Table"; Boolean)
        {
            Caption = 'Use Rounded Prices Table';
        }
        field(50; "Expected Quantity"; Decimal)
        {
            Caption = 'Expected Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(51; "Exp. Inventory Sales Value"; Decimal)
        {
            Caption = 'Exp. Inventory Sales Value';
        }
        field(52; "Exp. New Inventory Sales Value"; Decimal)
        {
            Caption = 'Exp. New Inventory Sales Value';
        }
        field(53; "Exp. Reduction Amount"; Decimal)
        {
            Caption = 'Exp. Reduction Amount';
        }
        field(58; "New Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'New Gross Sales Price (LCY)';
        }
        field(59; "Inventory Sales Value Price"; Decimal)
        {
            Caption = 'Inventory Sales Value Price';
        }
        field(60; "Inventory Sales Value"; Decimal)
        {
            Caption = 'Inventory Sales Value';
        }
        field(61; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(62; "New Inventory Sales Value"; Decimal)
        {
            Caption = 'New Inventory Sales Value';
        }
        field(63; "Reduction Amount"; Decimal)
        {
            Caption = 'Reduction Amount';
        }
        field(64; "Reduction Date"; Date)
        {
            Caption = 'Reduction Date';
        }
        field(65; Confirmed; Boolean)
        {
            Caption = 'Confirmed';
        }
        field(66; "Notification created"; Boolean)
        {
            Caption = 'Notification created';
        }
        field(67; "Customer Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group";
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Entry No.")
        {
            Clustered = true;
            SumIndexFields = "Expected Quantity", "Exp. Inventory Sales Value", "Exp. New Inventory Sales Value", "Exp. Reduction Amount", "Inventory Sales Value", Quantity, "New Inventory Sales Value", "Reduction Amount";
        }
        key(Key2; "Document No.", "Item No.", "Variant Code")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Item No.", "Variant Code", "Serial No.", "Lot No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; "Document No.", "Item No.", "Colour Code")
        {
            MaintainSIFTIndex = false;
        }
        key(Key5; "Document No.", "Item Category Code")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Expected Quantity", "Exp. Inventory Sales Value", "Exp. Reduction Amount", "Exp. New Inventory Sales Value", "Inventory Sales Value", Quantity, "New Inventory Sales Value", "Reduction Amount";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        // Text001_L: Label 'The entries can not be deleted from %1. The status of the document %2 is %3.';
        EntriesCannotBeDeletedErr: Label 'The entries can not be deleted from %1.', Comment = '%1';
        // PriceManagment_LT: Record "Price Management";
    begin
        // if PriceManagment_LT.Get("Document No.") then begin
        //     if not (PriceManagment_LT.Status in [PriceManagment_LT.Status::Open, PriceManagment_LT.Status::"3"]) then
        Error(StrSubstNo(EntriesCannotBeDeletedErr, TableCaption()));
        // end;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

