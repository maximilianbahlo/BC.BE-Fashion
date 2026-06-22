namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Vendor;

table 5618869 "Purch Matrix Header"
{
    Caption = 'Purch Matrix Header';
    DataClassification = CustomerContent;
    DrillDownPageId = "Purch Matrix";
    LookupPageId = "Purch Matrix";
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
        field(4; "Matrix Recording by Sliding"; Boolean)
        {
            Caption = 'Matrix Recording by Sliding (< >)';
            ToolTip = 'Specifies whether the user can record matrix by sliding through colours.';
        }
        field(5; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            ToolTip = 'Specifies the buy-from vendor no.';
            TableRelation = Vendor;
        }

        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the Location Code.';
            TableRelation = Location;
        }
        field(7; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the expected receipt date.';
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item no.';
            TableRelation = Item;
        }
        field(9; Colour; Code[35])
        {
            Caption = 'Colour';
            ToolTip = 'Specifies the colour.';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(10; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            ToolTip = 'Specifies the size run.';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(11; "Season Code"; Code[10])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season code.';
            TableRelation = "BET FN Season".Code;
            Editable = false;
        }

        field(12; "Division Code"; Code[10])
        {
            Caption = 'Division Code';
            ToolTip = 'Specifies the division code.';
            TableRelation = "BET FN Division".Code;
            Editable = false;
        }

        field(13; "Main Waregroup Code"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            ToolTip = 'Specifies the main waregroup code.';
            TableRelation = "BET FN Main Waregroup".Code;
            Editable = false;
        }

        field(14; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category code.';
            TableRelation = "Item Category".Code;
            Editable = false;
        }

        field(15; "Brand Code"; Code[10])
        {
            Caption = 'Brand Code';
            ToolTip = 'Specifies the brand code.';
            TableRelation = "BET FN Brand".Code;
            Editable = false;
        }
        field(16; "Matrix Recording Type"; Enum "Matrix Recording Type")
        {
            Caption = 'Matrix Recording Type';
            ToolTip = 'Specifies the matrix recording type.';
        }
        field(17; "Distribution Direction"; Enum "Distribution Direction")
        {
            Caption = 'Distribution Direction';
            ToolTip = 'Specifies the distribution direction.';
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
            BlankZero = true;
            AutoFormatType = 10;
            AutoFormatExpression = '<Precision,0:2><Standard Format,1>';
        }
#pragma warning restore LC0092
        field(100; "Buy-from Vendor Name"; Text[100])
        {
            Caption = 'Buy-from Vendor Name';
            ToolTip = 'Specifies the buy-from vendor name.';
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor".Name where("No." = field("Buy-from Vendor No.")));
            Editable = false;
        }

    }
    keys
    {
        key(PK; "Source Type", "Source No.", "Entry No.")
        {
        }
        key(Key1; "Source No.", "Entry No.", "Source Type")
        {
            Clustered = true;
        }
    }
}
