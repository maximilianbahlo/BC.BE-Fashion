namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;

table 5618870 "Purch Matrix Line"
{
    Caption = 'Purch Matrix Line';
    DataClassification = CustomerContent;
    AllowInCustomizations = AsReadOnly;
    DrillDownPageId = "Purch Matrix Lines";
    LookupPageId = "Purch Matrix Lines";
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
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line no.';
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
        field(11; "Location Ranking"; Integer)
        {
            Caption = 'Location Ranking';
            ToolTip = 'Specifies the location ranking.';
            BlankZero = true;
            MinValue = 0;
        }
        field(12; "Direct Shipment"; Boolean)
        {
            Caption = 'Direct Shipment';
            ToolTip = 'Indicates that the location has direct shipment.';
        }
        field(13; "Default Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the lot number.';
        }
        field(14; "Lot Quantity"; Decimal)
        {
            Caption = 'Lot Quantity';
            ToolTip = 'Specifies the lot quantity.';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            AutoFormatType = 10;
            AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
        }
        field(15; "Line Type"; Enum "Matrix Line Type")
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
        key(PK; "Source Type", "Source No.", "Line No.")
        {
        }
        key(Key1; "Source No.", "Line No.", "Source Type")
        {
            Clustered = true;
        }
    }
}
