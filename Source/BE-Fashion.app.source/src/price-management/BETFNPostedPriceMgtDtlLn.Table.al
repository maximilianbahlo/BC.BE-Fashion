/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079259 "BET FN Posted Price Mgt Dtl Ln"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Pstd. Price Management Detail Line';
    DrillDownPageID = "BET FN Posted Pr Mgt Dtl Lns";
    LookupPageID = "BET FN Posted Pr Mgt Dtl Lns";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Price Mgt Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(4; Prepared; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepared';
        }
        field(5; "Preparing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Preparing Date';
        }
        field(7; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(11; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(13; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(14; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(15; "Serial No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Serial No.';
        }
        field(16; "Lot No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot No.';
        }
        field(17; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
        }
        field(20; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(21; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(22; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(23; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(24; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(25; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(26; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
        }
        field(27; "Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Price (LCY)';
        }
        field(28; "Curr. Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Curr. Gross Sales Price (LCY)';
        }
        field(30; "Reduction Method"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Method';
            OptionCaption = 'New Gross Sales Price,Reduction %,Reduction Amount';
            OptionMembers = "New Gross Sales Price","Reduction %","Reduction Amount";
        }
        field(31; Value; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Value';
        }
        field(32; "Change Gross Sales Prices"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Gross Sales Prices';
        }
        field(33; "Change Sales Price Table"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Sales Price Table';
        }
        field(34; "Change Item Cards"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Item Cards';
            InitValue = true;
        }
        field(35; "Change Label Prices"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Label Prices';
        }
        field(36; "New Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Label Price (LCY)';
        }
        field(37; "Use Rounded Prices Table"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Rounded Prices Table';
        }
        field(50; "Expected Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(51; "Exp. Inventory Sales Value"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Exp. Inventory Sales Value';
        }
        field(52; "Exp. New Inventory Sales Value"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Exp. New Inventory Sales Value';
        }
        field(53; "Exp. Reduction Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Exp. Reduction Amount';
        }
        field(58; "New Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Gross Sales Price (LCY)';
        }
        field(59; "Inventory Sales Value Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Sales Value Price';
        }
        field(60; "Inventory Sales Value"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Sales Value';
        }
        field(61; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(62; "New Inventory Sales Value"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Inventory Sales Value';
        }
        field(63; "Reduction Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Amount';
        }
        field(67; "Customer Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group";
        }
        field(70; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(71; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Entry No.")
        {
            Clustered = true;
            SumIndexFields = "Expected Quantity", "Exp. Inventory Sales Value", "Exp. New Inventory Sales Value", "Exp. Reduction Amount", "Inventory Sales Value", Quantity, "New Inventory Sales Value", "Reduction Amount";
        }
        key(Key2; "Serial No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Document No.", "Item No.", "Variant Code")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; "Ident Numbers Type", "Item No.", "Variant Code", "Serial No.", "Lot No.", "Posting Date")
        {
            MaintainSIFTIndex = false;
        }
        key(Key5; "Lot No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key6; "Item No.", "Variant Code")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

