/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
table 5079293 "BET FN Distribution Entry"
{
    // BEDAV DAN #786 14.12.16 erstellt

    Caption = 'Distribution Entry';
    DataCaptionFields = "Allocation Type", "Distribution No.";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Allocation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Type';
            OptionCaption = 'Inventory,Purchase,Receipt';
            OptionMembers = Inventory,Purchase,Receipt;
        }
        field(3; "Distribution No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(4; "Distribution Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal,Shop Class Proposal,Blank,Lot Qty';
            OptionMembers = Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal,"Shop Class Proposal",Blank,"Lot Qty";
        }
        field(5; "Distribution Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(6; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(7; "Distribute from Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Distribute from Location Code';
            Editable = false;
            TableRelation = Location;
        }
        field(8; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(9; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(10; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = FIELD("Item No."));
        }
        field(11; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned" where("Item No." = field("Item No."));
        }
        field(12; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(13; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(16; Ranking; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Ranking';
        }
        field(17; "Ranking %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Ranking %';
            Editable = false;
        }
        field(19; "Packing Units"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Packing Units';
        }
        field(20; "Qty. (Distributed)"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. (Distributed)';
        }
        field(21; "Direct Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Shipment';
        }
        field(22; "Purchase Order Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order Created';
            Editable = false;
        }
        field(23; "Transfer Order Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Order Created';
            Editable = false;
        }
        field(24; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Editable = false;
            TableRelation = if ("Purchase Order Created" = const(true)) "Purchase Header"."No." where("Document Type" = const(Order))
            else
            if ("Transfer Order Created" = const(true)) "Transfer Header"."No.";
        }
        field(25; Stored; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Stored';
            Editable = false;
        }
        field(26; "Shop Class Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Filialklassencode';
            TableRelation = if ("Distribution Line Type" = const(Branch)) "BET FN Shop Class Assgd"."Shop Class Code" where("Location Code" = field("Location Code"))
            else
            if ("Distribution Line Type" = const("Shop Class Proposal")) "BET FN Shop Classification".Code;
        }
        field(27; Category; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Category';
            OptionCaption = ' ,F,A,B,L,E,D';
            OptionMembers = " ",F,A,B,L,E,D;
        }
        field(30; "Initial Distribution"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Erstverteilung';
        }
        field(31; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(32; "Source Subtype"; Enum "Purchase Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(33; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(34; "Origin Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ursprungsbestellnr.';
        }
        field(35; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
        }
        field(36; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Price (LCY)';
        }
        field(37; "Unit Cost (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Unit Cost (LCY)';
        }
        field(50; "Registering Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Speicherdatum';
        }
        field(51; "Registering Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Speicherzeit';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code", "Distribution No.")
        {
        }
        key(Key3; "Distribution No.", "Item No.", "Variant Code", "Allocation Type")
        {
        }
        key(Key4; "Source No.", "Source Type", "Distribution No.")
        {
        }
    }

    fieldgroups
    {
    }
}

