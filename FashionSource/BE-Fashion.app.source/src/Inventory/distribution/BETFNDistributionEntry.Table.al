/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
table 5079293 "BET FN Distribution Entry"
{

    Caption = 'Distribution Entry';
    DataCaptionFields = "Allocation Type", "Distribution No.";
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Distribution Entry List";
    DrillDownPageId = "BET FN Distribution Entry List";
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
        field(2; "Allocation Type"; Option)
        {
            Caption = 'Allocation Type';
            OptionCaption = 'Inventory,Purchase,Receipt';
            OptionMembers = Inventory,Purchase,Receipt;
            ToolTip = 'Specifies the Allocation Type.';
        }
        field(3; "Distribution No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Distribution No.';
        }
        field(4; "Distribution Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = 'Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal,Shop Class Proposal,Blank,Lot Qty';
            OptionMembers = Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal,"Shop Class Proposal",Blank,"Lot Qty";
            ToolTip = 'Specifies the Distribution Line Type.';
        }
        field(5; "Distribution Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Distribution Line No.';
        }
        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(7; "Distribute from Location Code"; Code[10])
        {
            Caption = 'Distribute from Location Code';
            Editable = false;
            TableRelation = Location;
            ToolTip = 'Specifies the location code from which will be distributed.';
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(9; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(10; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(11; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(12; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(13; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(16; Ranking; Decimal)
        {
            BlankZero = true;
            Caption = 'Ranking';
            ToolTip = 'Specifies the Ranking.';
        }
        field(17; "Ranking %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Ranking %';
            Editable = false;
            ToolTip = 'Specifies the Ranking %.';
        }
        field(19; "Packing Units"; Integer)
        {
            BlankZero = true;
            Caption = 'Packing Units';
            ToolTip = 'Specifies the Packing Units.';
        }
        field(20; "Qty. (Distributed)"; Boolean)
        {
            Caption = 'Qty. (Distributed)';
            ToolTip = 'Specifies the Quantity (Distributed).';
        }
        field(21; "Direct Shipment"; Boolean)
        {
            Caption = 'Direct Shipment';
            ToolTip = 'Specifies if Direct Shipment is used.';
        }
        field(22; "Purchase Order Created"; Boolean)
        {
            Caption = 'Purchase Order Created';
            Editable = false;
            ToolTip = 'Specifies if a purchase order was created.';
        }
        field(23; "Transfer Order Created"; Boolean)
        {
            Caption = 'Transfer Order Created';
            Editable = false;
            ToolTip = 'Specifies the a transfer order was created.';
        }
        field(24; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            TableRelation = if ("Purchase Order Created" = const(true)) "Purchase Header"."No." where("Document Type" = const(Order))
            else
            if ("Transfer Order Created" = const(true)) "Transfer Header"."No.";
            ToolTip = 'Specifies the Document No.';
        }
        field(25; Stored; Boolean)
        {
            Caption = 'Stored';
            Editable = false;
            ToolTip = 'Specifies "Stored".';
        }
        field(26; "Shop Class Code"; Code[10])
        {
            Caption = 'Filialklassencode';
            TableRelation = if ("Distribution Line Type" = const(Branch)) "BET FN Shop Class Assigned"."Shop Class Code" where("Location Code" = field("Location Code"))
            else
            if ("Distribution Line Type" = const("Shop Class Proposal")) "BET FN Shop Classification".Code;
            ToolTip = 'Specifies the Shop Class Code.';
        }
        field(27; Category; Option)
        {
            Caption = 'Category';
            OptionCaption = ' ,F,A,B,L,E,D';
            OptionMembers = " ",F,A,B,L,E,D;
            ToolTip = 'Specifies the Category.';
        }
        field(30; "Initial Distribution"; Boolean)
        {
            Caption = 'Erstverteilung';
            ToolTip = 'Specifies if the distribution was an initial distribution.';
        }
        field(31; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
        }
        field(32; "Source Subtype"; Enum "Purchase Document Type")
        {
            Caption = 'Source Subtype';
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(33; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source No.';
        }
        field(34; "Origin Order No."; Code[20])
        {
            Caption = 'Ursprungsbestellnr.';
            ToolTip = 'Specifies the Origin Order No.';
        }
        field(35; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the Expected Receipt Date.';
        }
        field(36; "Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Gross Sales Price (LCY).';
        }
        field(37; "Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Cost (LCY)';
            ToolTip = 'Specifies the Unit Cost (LCY).';
        }
        field(50; "Registering Date"; Date)
        {
            Caption = 'Speicherdatum';
            ToolTip = 'Specifies the Registering Date.';
        }
        field(51; "Registering Time"; Time)
        {
            Caption = 'Speicherzeit';
            ToolTip = 'Specifies the Registering Time.';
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

