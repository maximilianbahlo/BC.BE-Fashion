/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079253 "BET FN Price Mgt Detail Line"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FL 23.02.17 Tablerelation auf fehlende Tabelle 5079201 in den Feldern 15f entfernt
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Price Management Detail Line';
    DrillDownPageId = "BET FN Price Mgt Dtl Lns";
    LookupPageId = "BET FN Price Mgt Dtl Lns";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Price Mgt Header";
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
        field(22; "Size Code"; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Item No."));
            ToolTip = 'Specifies the Size Code.';
        }
        field(23; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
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
            ToolTip = 'Specifies the Reduction Method.';
        }
        field(31; Value; Decimal)
        {
            Caption = 'Value';
            ToolTip = 'Specifies the Value.';
        }
        field(32; "Change Gross Sales Prices"; Boolean)
        {
            Caption = 'Change Gross Sales Prices';
            ToolTip = 'Specifies if the Gross Sales Prices will be changed.';
        }
        field(33; "Change Sales Price Table"; Boolean)
        {
            Caption = 'Change Sales Price Table';
            ToolTip = 'Specifies if the sales price in the sales price table will be changed.';
        }
        field(34; "Change Item Cards"; Boolean)
        {
            Caption = 'Change Item Cards';
            InitValue = true;
            ToolTip = 'Specifies if the sales price on the item will be changed.';
        }
        field(35; "Change Label Prices"; Boolean)
        {
            Caption = 'Change Label Prices';
            ToolTip = 'Specifies if the label prices will be changed.';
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
        field(64; "Reduction Date"; Date)
        {
            Caption = 'Reduction Date';
            ToolTip = 'Specifies the Reduction Date.';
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
            ToolTip = 'Specifies the Customer Price Group.';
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Item No.", "Variant Code", "Serial No.", "Lot No.")
        {
            MaintainSiftIndex = false;
        }
        key(Key4; "Document No.", "Item No.", "Colour Code")
        {
            MaintainSiftIndex = false;
        }
        key(Key5; "Document No.", "Item Category Code")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "Expected Quantity", "Exp. Inventory Sales Value", "Exp. Reduction Amount", "Exp. New Inventory Sales Value", "Inventory Sales Value", Quantity, "New Inventory Sales Value", "Reduction Amount";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PriceManagment_LT: Record "BET FN Price Mgt Header";
        EntriesCannotBeDeletedErr: Label 'The price management detail line %1 cannot be deleted. The status of the document %2 is %3.', Comment = '%1 %2 %3';
    begin
        PriceManagment_LT.Get("Document No.");
        if not (PriceManagment_LT.Status in [PriceManagment_LT.Status::Open]) then
            Error(EntriesCannotBeDeletedErr, Rec."Entry No.", PriceManagment_LT."No.", Format(PriceManagment_LT.Status));
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

