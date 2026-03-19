namespace BeTerna.Fashion.Inventory.Availability.Document;

using Microsoft.Inventory.Item;

table 5079489 "Availability Document Assigned"
{
    Caption = 'Availability Document Assigned';
    DataClassification = CustomerContent;
    LookupPageId = "Avail Docs Assigned";
    DrillDownPageId = "Avail Docs Assigned";
    TableType = Temporary;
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
        field(2; "Company Name"; Text[30])
        {
            Caption = 'Company Name';
            ToolTip = 'Specifies the Company Name.';
        }
        field(3; "Document Type"; Enum "Avail Doc Document Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Document Type.';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
AllowInCustomizations = AsReadOnly;           
        }
        field(5; "Sell-to/Buy-from"; Code[20])
        {
            Caption = 'Sell-to/Buy-from';
            ToolTip = 'Specifies the Sell-to/Buy-from.';
        }
        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the Location Code.';
        }
        field(7; "Date"; Date)
        {
            Caption = 'Date';
            ToolTip = 'Specifies the Date.';
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(9; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(10; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."), "BET FN Colour" = field(Colour), "BET FN Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(11; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(12; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(13; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "Item Variant"."BET FN Size" where("Item No." = field("Item No."), "BET FN Colour" = field(Colour), "BET FN Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(14; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the Quantity.';
            DecimalPlaces = 0 : 5;
        }
        field(15; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            ToolTip = 'Specifies the Quantity (Base).';
            DecimalPlaces = 0 : 5;
        }
        field(16; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            ToolTip = 'Specifies the Outstanding Quantity.';
            DecimalPlaces = 0 : 5;
        }
        field(17; "Outstanding Quantity (Base)"; Decimal)
        {
            Caption = 'Outstanding Quantity (Base)';
            ToolTip = 'Specifies the Outstanding Quantity (Base).';
            DecimalPlaces = 0 : 5;
        }
        field(18; "Quantity in Whse. Shpt."; Decimal)
        {
            Caption = 'Quantity in Warehouse Shipment';
            ToolTip = 'Specifies the Quantity in Warehouse Shipment.';
            DecimalPlaces = 0 : 5;
        }
        field(19; "Quantity in Whse. Shpt. (Base)"; Decimal)
        {
            Caption = 'Quantity in Warehouse Shipment (Base)';
            ToolTip = 'Specifies the Quantity in Warehouse Shipment (Base).';
            DecimalPlaces = 0 : 5;
        }
        field(20; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
            ToolTip = 'Specifies the Unit of Measure.';
        }
        field(21; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            ToolTip = 'Specifies the Qty. per Unit of Measure.';
            DecimalPlaces = 0 : 5;
            InitValue = 1;
        }
        field(22; Overdue; Boolean)
        {
            Caption = 'Overdue';
            ToolTip = 'Specifies, whether the document is overdue.';
        }
        field(23; "Unit of Measure (Base)"; Code[10])
        {
            Caption = 'Base Unit of Measure';
            ToolTip = 'Specifies the Base Unit of Measure.';
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
