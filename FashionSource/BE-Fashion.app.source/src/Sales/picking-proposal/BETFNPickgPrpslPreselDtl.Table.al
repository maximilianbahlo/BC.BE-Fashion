/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232719 "BET FN Pickg Prpsl Presel Dtl"
{

    Caption = 'Picking Proposal Presel. Det.';
    DrillDownPageId = "BET FN Pickg Prpsl Presel Dtl";
    LookupPageId = "BET FN Pickg Prpsl Presel Dtl";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Picking Proposal Header"."No.";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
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
        field(5; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(7; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Removed;
            ObsoleteReason = '#38558: replaced by GTIN Code, switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(18; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(8; "Outstanding Amount (LCY)"; Decimal)
        {
            Caption = 'Outstanding Amount (LCY)';
            ToolTip = 'Specifies the Outstanding Amount (LCY).';
        }
        field(9; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            ToolTip = 'Specifies the Outstanding Quantity.';
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(11; "Shipment Amount (LCY)"; Decimal)
        {
            Caption = 'Shipment Amount (LCY)';
            ToolTip = 'Specifies the Shipment Amount (LCY).';
        }
        field(12; "Shipment Quantity"; Decimal)
        {
            Caption = 'Shipment Quantity';
            ToolTip = 'Specifies the Shipment Quantity.';
        }
        field(16; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(17; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(19; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(20; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(21; "Source Subtype"; Enum "Sales Document Type")
        {
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(22; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        field(23; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
            ToolTip = 'Specifies the Source Line No.';
        }
        field(24; "Source Document"; Option)
        {
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
            ToolTip = 'Specifies the Source Document.';
        }
        field(28; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
        }
        field(29; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
            ToolTip = 'Specifies the Ship-to Code.';
        }
        field(30; "Customer Group"; Code[20])
        {

            Caption = 'Customer Group';
            TableRelation = "BET FN Customer Group";
        }
        field(31; "Sell-to Name"; Text[50])
        {
            Caption = 'Sell-to Name';
            Editable = false;
        }
        field(32; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the shipment date of the sales line.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Source No.", "Source Line No.", "Source Type", "Source Subtype")
        {
        }
        key(Key3; "Document No.", "Source No.", "Ship-to Code", "Source Document")
        {
            IncludedFields = "Outstanding Quantity", "Outstanding Amount (LCY)";
        }

    }

    fieldgroups
    {
    }
}

