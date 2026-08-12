table 5232619 "BET FN Comp Prov Post Entry"
{
    Caption = 'Component Providing Posting Entry';
    DataClassification = CustomerContent;
    DrillDownPageId = "BET FN Comp Prov Post Entries";
    LookupPageId = "BET FN Comp Prov Post Entries";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the sequential posting entry number.';
            AutoIncrement = true;
        }
        field(10; "Source Type"; Enum "BET FN Comp Prov Post Src Type")
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies which posting process created this entry.';
        }
        field(20; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the posting date of the documented movement.';
        }
        field(21; "Posting DateTime"; DateTime)
        {
            Caption = 'Posting DateTime';
            ToolTip = 'Specifies the timestamp when the entry was written.';
        }
        field(30; "Component Prov. Document No."; Code[20])
        {
            Caption = 'Component Providing Document No.';
            ToolTip = 'Specifies the related component providing document.';
            TableRelation = "BET FN Component Providing Hdr";
        }
        field(31; "Component Prov. Doc. Line No."; Integer)
        {
            Caption = 'Component Providing Document Line No.';
            ToolTip = 'Specifies the related component providing line.';
        }
        field(32; "Detail Line No."; Integer)
        {
            Caption = 'Detail Line No.';
            ToolTip = 'Specifies the related component providing detail line.';
        }
        field(40; "Purchase Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Purchase Document Type';
            ToolTip = 'Specifies the related purchase document type.';
        }
        field(41; "Purchase Document No."; Code[20])
        {
            Caption = 'Purchase Document No.';
            ToolTip = 'Specifies the related purchase document number.';
            TableRelation = "Purchase Header"."No." where("Document Type" = field("Purchase Document Type"));
        }
        field(42; "Purchase Document Line No."; Integer)
        {
            Caption = 'Purchase Document Line No.';
            ToolTip = 'Specifies the related purchase document line number.';
        }
        field(43; "Purchase Component Line No."; Integer)
        {
            Caption = 'Purchase Component Line No.';
            ToolTip = 'Specifies the related purchase component line number.';
        }
        field(50; "Transfer Order No."; Code[20])
        {
            Caption = 'Transfer Order No.';
            ToolTip = 'Specifies the related transfer order number.';
            TableRelation = "Transfer Header";
        }
        field(51; "Transfer Order Line No."; Integer)
        {
            Caption = 'Transfer Order Line No.';
            ToolTip = 'Specifies the related transfer order line number.';
        }
        field(52; "Transfer Shipment No."; Code[20])
        {
            Caption = 'Transfer Shipment No.';
            ToolTip = 'Specifies the related posted transfer shipment number.';
            TableRelation = "Transfer Shipment Header";
        }
        field(53; "Warehouse Shipment No."; Code[20])
        {
            Caption = 'Warehouse Shipment No.';
            ToolTip = 'Specifies the related warehouse shipment number.';
            TableRelation = "Warehouse Shipment Header";
        }
        field(54; "Posted Warehouse Shipment No."; Code[20])
        {
            Caption = 'Posted Warehouse Shipment No.';
            ToolTip = 'Specifies the related posted warehouse shipment number.';
            TableRelation = "Posted Whse. Shipment Header";
        }
        field(60; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the component item.';
            TableRelation = Item;
        }
        field(61; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            ToolTip = 'Specifies the component variant.';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(62; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the lot documented by this posting entry.';
        }
        field(65; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the secondary item number.';
        }
        field(66; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the colour of the component item.';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(67; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            ToolTip = 'Specifies the size run of the component item.';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(68; Size; Code[10])
        {
            Caption = 'Size Code';
            ToolTip = 'Specifies the size of the component item.';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(63; "Component Location Code"; Code[10])
        {
            Caption = 'Component Location Code';
            ToolTip = 'Specifies the component location used for this entry.';
            TableRelation = Location;
        }
        field(64; "Vendor Component Location Code"; Code[10])
        {
            Caption = 'Vendor Component Location Code';
            ToolTip = 'Specifies the vendor component location used for this entry.';
            TableRelation = Location;
        }
        field(70; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the posted quantity in the component unit of measure.';
            DecimalPlaces = 0 : 5;
        }
        field(71; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            ToolTip = 'Specifies the posted quantity in base units.';
            DecimalPlaces = 0 : 5;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Component Prov. Document No.", "Component Prov. Doc. Line No.", "Entry No.")
        {
        }
        key(Key3; "Purchase Document Type", "Purchase Document No.", "Purchase Document Line No.", "Purchase Component Line No.", "Entry No.")
        {
        }
        key(Key4; "Transfer Order No.", "Transfer Order Line No.", "Entry No.")
        {
        }
    }
}