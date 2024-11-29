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
    DrillDownPageId = "BET FN Posted Pr Mgt Dtl Lns";
    LookupPageId = "BET FN Posted Pr Mgt Dtl Lns";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Price Mgt Header";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(3; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(4; Prepared; Boolean)
        {
            Caption = 'Prepared';
        }
        field(5; "Preparing Date"; Date)
        {
            Caption = 'Preparing Date';
        }
        field(7; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(13; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(14; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(15; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
            ToolTip = 'Specifies the Serial No.';
        }
        field(16; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the Lot No.';
        }
        field(17; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
        }
        field(20; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
        }
        field(21; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(22; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(23; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(24; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(25; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(26; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(27; "Label Price (LCY)"; Decimal)
        {
            Caption = 'Label Price (LCY)';
            ToolTip = 'Specifies the Label Price (LCY).';
        }
        field(28; "Curr. Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Curr. Gross Sales Price (LCY)';
            ToolTip = 'Specifies the current Gross Sales Price (LCY).';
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
            ToolTip = 'Specifies the New Label Price (LCY).';
        }
        field(37; "Use Rounded Prices Table"; Boolean)
        {
            Caption = 'Use Rounded Prices Table';
        }
        field(38; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code35 -> Code50';
            ToolTip = 'Specifies the Vendor Item No.';
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
        }
        field(50; "Expected Quantity"; Decimal)
        {
            Caption = 'Expected Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Expected Quantity.';
        }
        field(51; "Exp. Inventory Sales Value"; Decimal)
        {
            Caption = 'Exp. Inventory Sales Value';
            ToolTip = 'Specifies the sales value for the expected inventory.';
        }
        field(52; "Exp. New Inventory Sales Value"; Decimal)
        {
            Caption = 'Exp. New Inventory Sales Value';
            ToolTip = 'Specifies the sales value for the expected new inventory .';
        }
        field(53; "Exp. Reduction Amount"; Decimal)
        {
            Caption = 'Exp. Reduction Amount';
            ToolTip = 'Specifies the expected reduction amount.';
        }
        field(58; "New Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'New Gross Sales Price (LCY)';
            ToolTip = 'Specifies the New Gross Sales Price (LCY).';
        }
        field(59; "Inventory Sales Value Price"; Decimal)
        {
            Caption = 'Inventory Sales Value Price';
            ToolTip = 'Specifies the Inventory Sales Value Price.';
        }
        field(60; "Inventory Sales Value"; Decimal)
        {
            Caption = 'Inventory Sales Value';
            ToolTip = 'Specifies the sales value of the inventory.';
        }
        field(61; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(62; "New Inventory Sales Value"; Decimal)
        {
            Caption = 'New Inventory Sales Value';
            ToolTip = 'Specifies the sales value of the new inventory.';
        }
        field(63; "Reduction Amount"; Decimal)
        {
            Caption = 'Reduction Amount';
            ToolTip = 'Specifies the Reduction Amount.';
        }
        field(67; "Customer Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group";
            ToolTip = 'Specifies the Customer Price Group.';
        }
        field(70; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
        }
        field(71; "Source Line No."; Integer)
        {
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Document No.", "Item No.", "Variant Code")
        {
            MaintainSiftIndex = false;
        }
        key(Key4; "Ident Numbers Type", "Item No.", "Variant Code", "Serial No.", "Lot No.", "Posting Date")
        {
            MaintainSiftIndex = false;
        }
        key(Key5; "Lot No.")
        {
            MaintainSiftIndex = false;
        }
        key(Key6; "Item No.", "Variant Code")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
}

