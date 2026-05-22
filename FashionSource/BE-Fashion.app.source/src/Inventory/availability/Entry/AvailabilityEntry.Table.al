namespace BeTerna.Fashion.Inventory.Availability.Entry;

using BeTerna.Fashion.Manufactoring.ProductPlanning;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;

/// <summary>
/// [availability]
/// Modules:
/// </summary>
table 5079464 "Availability Entry"
{
    Caption = 'Availability Entry';
    DataCaptionFields = "Item No.", "Item No. 2";
    DataClassification = CustomerContent;
    LookupPageId = "Availability Entries";
    DrillDownPageId = "Availability Entries";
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
        field(2; "Line Type"; Enum "Availability Line Type")
        {
            Caption = 'Line Type';
            ToolTip = 'Specifies the Line Type.';
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(11; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(12; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."), "BET FN Colour" = field(Colour), "BET FN Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(13; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(14; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(15; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "Item Variant"."BET FN Size" where("Item No." = field("Item No."), "BET FN Colour" = field(Colour), "BET FN Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(16; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            ToolTip = 'Specifies the Size Sequence.';
        }
        field(17; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(18; "Outbound Whse. Handling Time"; DateFormula)
        {
            Caption = 'Outbound Warehouse Handling Time';
            ToolTip = 'Specifies the Outbound Warehouse Handling Time';
        }
        field(19; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
            ToolTip = 'Specifies the Unit of Measure.';
        }
        field(20; "Date"; Date)
        {
            Caption = 'Date';
            ToolTip = 'Specifies the Date.';
        }
        field(21; "Date (incl. Outbound Whse. HT)"; Date)
        {
            Caption = 'Date (incl. Outbound Whse. HT)';
            ToolTip = 'Specifies the Date inclusive Outbound Whse. Handling Time.';
        }
        field(23; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date.';
        }
        field(24; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the End Date.';
        }
        field(25; "Immediate Availability"; Boolean)
        {
            Caption = 'Immediate Availability';
            ToolTip = 'Specifies the Immediate Availability.';
        }
        field(26; "Plan Availability"; Boolean)
        {
            Caption = 'Plan Availability';
            ToolTip = 'Specifies the Plan Availability.';
        }
        field(27; "Incl. Overdue Pos. Adjmts."; Boolean)
        {
            Caption = 'Inclusive Overdue Positive Adjustments.';
            ToolTip = 'Specifies the Inclusive Overdue Positive Adjustments.';
        }
        field(28; Positive; Boolean)
        {
            Caption = 'Positive';
            ToolTip = 'Specifies, whether the calculated Available Quantity (expected) is positive or negative.';
        }
        field(29; Applied; Boolean)
        {
            Caption = 'Applied';
            ToolTip = 'Specifies, whether the Entry is Applied.';
        }
        field(30; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            ToolTip = 'Specifies the Qty. per Unit of Measure.';
            DecimalPlaces = 0 : 5;
            InitValue = 1;
        }
        field(31; "Product Planning Code"; Code[20])
        {
            Caption = 'Product Planning Code';
#pragma warning disable AL0432
            TableRelation = "BET FN Product Planning";
#pragma warning restore AL0432
            ToolTip = 'Specifies the Product Planning Code (obsolete).';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by "Prod Deliv Planning Entry No" field which references the new "Product Delivery Planning" table.';
            ObsoleteTag = '27.6';
        }
        field(32; "Non Variant"; Boolean)
        {
            Caption = 'Non Variant';
            ToolTip = 'Specifies wether the item has Non Variant.';
        }
        field(33; "Prod Deliv Planning Entry No"; Integer)
        {
            Caption = 'Product Delivery Planning Entry No.';
            TableRelation = "Product Delivery Planning"."Entry No.";
            ToolTip = 'Specifies the Entry No. of the Product Delivery Planning record.';
        }
        field(100; "Available Qty. (expected)"; Decimal)
        {
            Caption = 'Available Quantity (expected)';
            ToolTip = 'Specifies the Available Quantity (expected).';
            DecimalPlaces = 0 : 5;
        }
        field(101; "Available Qty. (actual)"; Decimal)
        {
            Caption = 'Available Quantity (actual)';
            ToolTip = 'Specifies the Available Quantity (actual).';
            DecimalPlaces = 0 : 5;
        }
        field(102; "Inventory Qty."; Decimal)
        {
            Caption = 'Inventory Quantity';
            ToolTip = 'Specifies the Inventory Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(103; "Product Plan Qty."; Decimal)
        {
            Caption = 'Product Plan Quantity';
            ToolTip = 'Specifies the Product Plan Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(104; "Available Qty. (cumulative)"; Decimal)
        {
            Caption = 'Available Qty. (cumulative)';
            ToolTip = 'Specifies the Available Qty. (cumulative).';
            DecimalPlaces = 0 : 5;
        }
        field(200; "Negative Adjmt. Qty."; Decimal)
        {
            Caption = 'Negative Adjmt. Quantity';
            ToolTip = 'Specifies the Negative Adjmt. Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(201; "Sales Order Qty."; Decimal)
        {
            Caption = 'Sales Order Quantity';
            ToolTip = 'Specifies the Sales Order Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(202; "Sales Order Qty. (Current SO)"; Decimal)
        {
            Caption = 'Sales Order Quantity (Current SO)';
            ToolTip = 'Specifies the Sales Order Quantity (Current SO).';
            DecimalPlaces = 0 : 5;
        }
        field(203; "Block Order Qty."; Decimal)
        {
            Caption = 'Block Order Quantity';
            ToolTip = 'Specifies the Block Order Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(204; "Warehouse Shipment Qty"; Decimal)
        {
            Caption = 'Warehouse Shipment Quantity';
            ToolTip = 'Specifies the Warehouse Shipment Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(205; "Transfer Shpmt. Qty."; Decimal)
        {
            Caption = 'Transfer Shipment Quantity';
            ToolTip = 'Specifies the Transfer Shipment Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(206; "Ass. Neg. Adjmt. Qty."; Decimal)
        {
            Caption = 'Assembly Negative Adjustment Quantity';
            ToolTip = 'Specifies the Assembly Negative Adjustment Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(207; "Production Order Comp. Qty."; Decimal)
        {
            Caption = 'Production Order Component Quantity';
            ToolTip = 'Specifies the Production Order Component Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(300; "Positive Adjmt. Qty."; Decimal)
        {
            Caption = 'Positive Adjustment Quantity';
            ToolTip = 'Specifies the Positive Adjustment Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(301; "Purchase Order Qty."; Decimal)
        {
            Caption = 'Purchase Order Quantity';
            ToolTip = 'Specifies the Purchase Order Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(302; "Advice Qty."; Decimal)
        {
            Caption = 'Advice Quantity';
            ToolTip = 'Specifies the Advice Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(303; "Transfer Rcpt. Qty."; Decimal)
        {
            Caption = 'Transfer Receipt Quantity';
            ToolTip = 'Specifies the Transfer Receipt Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(304; "Ass. Pos. Adjmt. Qty."; Decimal)
        {
            Caption = 'Assembly Positive Adjustment Quantity';
            ToolTip = 'Specifies the Assembly Positive Adjustment Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(305; "Production Order Qty."; Decimal)
        {
            Caption = 'Production Order Quantity';
            ToolTip = 'Specifies the Production Order Quantity';
            DecimalPlaces = 0 : 5;
        }

    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Colour, "Size Run", "Size Sequence")
        {
        }
        key(Key3; "Item No.", "Variant Code", Date)
        {
        }

    }
}
