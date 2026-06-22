namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;

table 5618862 "Purchase Order Matrix Entry"
{
    Caption = 'Purchase Order Matrix Entry';
    DataClassification = CustomerContent;
    AllowInCustomizations = AsReadOnly;
    DrillDownPageId = "Purchase Order Matrix Entries";
    LookupPageId = "Purchase Order Matrix Entries";
    Access = Public;
    DataPerCompany = true;
    Extensible = true;

    fields
    {
        field(1; "Source Type"; Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the document type.';
        }
        field(2; "Source No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the document no.';
            TableRelation = "Purchase Header"."No." where("Document Type" = field("Source Type"));
        }
        field(3; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry no.';
        }
        field(4; "Source Location Code"; Code[10])
        {
            Caption = 'Source Location Code';
            ToolTip = 'Specifies the source location code.';
            TableRelation = Location;
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the Location Code.';
            TableRelation = Location;
        }
        field(6; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the expected receipt date.';
        }
        field(7; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item no.';
            TableRelation = Item;
        }
        field(8; Colour; Code[35])
        {
            Caption = 'Colour';
            ToolTip = 'Specifies the colour.';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(9; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            ToolTip = 'Specifies the size run.';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(10; "Matrix Recording Type"; Enum "Matrix Recording Type")
        {
            Caption = 'Matrix Recording Type';
            ToolTip = 'Specifies the matrix recording type.';
        }
        field(11; "Matrix Recording Value"; Code[20])
        {
            Caption = 'Matrix Recording Value';
            ToolTip = 'Specifies the matrix recording value.';
        }
        field(12; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity.';
            DecimalPlaces = 0 : 5;
            AutoFormatType = 10;
            AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
        }
        field(13; "Line Type"; Enum "Matrix Line Type")
        {
            Caption = 'Line Type';
            ToolTip = 'Specifies the line type.';
        }
        field(16; Indentation; Integer)
        {
            Caption = 'Indentation';
            ToolTip = 'Specifies the indentation level.';
            Editable = false;
        }
        field(17; "Location Ranking"; Integer)
        {
            Caption = 'Location Ranking';
            ToolTip = 'Specifies the location ranking.';
            BlankZero = true;
            MinValue = 0;
        }
        field(18; "Distribution Type"; Enum "Matrix Distribution Type")
        {
            Caption = 'Distribution Type';
            ToolTip = 'Specifies the distribution type.';
        }
#pragma warning disable LC0092
        field(19; "Distribution %"; Decimal)
        {
            Caption = 'Distribution %';
            ToolTip = 'Specifies the percentage of the total quantity that will be distributed.';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
            Editable = false;
            AutoFormatType = 10;
            AutoFormatExpression = '<Precision,0:2><Standard Format,1>';
        }
#pragma warning restore LC0092
        field(20; "Direct Shipment"; Boolean)
        {
            Caption = 'Direct Shipment';
            ToolTip = 'Indicates that the location has direct shipment.';
        }
        field(21; "Default Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the lot number.';
        }
        field(22; "Lot Quantity"; Decimal)
        {
            Caption = 'Lot Quantity';
            ToolTip = 'Specifies the lot quantity.';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            AutoFormatType = 10;
            AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
        }
        field(100; "Location Name"; Text[100])
        {
            Caption = 'Location Name';
            ToolTip = 'Specifies the location name.';
            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            FieldClass = FlowField;
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Source Type", "Source No.", "Entry No.")
        {
        }
        key(Key2; "Source No.", "Entry No.", "Source Type")
        {
            Clustered = true;
        }
        key(Key3; "Source No.", "Item No.", Colour, "Size Run", "Expected Receipt Date")
        {
        }
        key(Key4; "Line Type", "Item No.", "Colour", "Expected Receipt Date", "Matrix Recording Type")
        {
        }
    }
}
