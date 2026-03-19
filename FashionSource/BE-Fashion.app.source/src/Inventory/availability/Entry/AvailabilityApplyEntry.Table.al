namespace BeTerna.Fashion.Inventory.Availability.Entry;

using Microsoft.Inventory.Item;

table 5079488 "Availability Apply Entry"
{
    Caption = 'Availability Apply Entry';
    DataClassification = CustomerContent;
    LookupPageId = "Avail. Appl Entries";
    DrillDownPageId = "Avail. Appl Entries";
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

        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(3; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }

        field(10; "Quantity to Apply"; Decimal)
        {
            Caption = 'Quantity to Apply';
            ToolTip = 'Specifies the Quantity to Apply.';
            DecimalPlaces = 0 : 5;
        }
        field(11; "Quantity Applyable"; Decimal)
        {
            Caption = 'Quantity Applyable';
            ToolTip = 'Specifies the Quantity Applyable.';
            DecimalPlaces = 0 : 5;
        }
        field(12; "Quantity Applied"; Decimal)
        {
            Caption = 'Quantity Applied';
            ToolTip = 'Specifies the Quantity Applied.';
            DecimalPlaces = 0 : 5;
        }
        field(13; "Outstanding Quantity to Apply"; Decimal)
        {
            Caption = 'Outstanding Quantity to Apply';
            ToolTip = 'Specifies the Outstanding Quantity to Apply.';
            DecimalPlaces = 0 : 5;
        }
        field(14; "Outstanding Quantity Applyable"; Decimal)
        {
            Caption = 'Outstanding Quantity Applyable';
            ToolTip = 'Specifies the Outstanding Quantity Applyable.';
            DecimalPlaces = 0 : 5;
        }
        field(100; "Avail. Entry No."; Integer)
        {
            Caption = 'Avail. Entry No.';
            ToolTip = 'Specifies the Availability Entry No.';
        }
        field(101; "Avail. Entry Date"; Date)
        {
            Caption = 'Avail. Entry Date';
            ToolTip = 'Specifies the Availailability Entry Date.';
        }
        field(102; "Avail. Entry No. to"; Integer)
        {
            Caption = 'Avail. Entry No. to';
            ToolTip = 'Specifies the Availability Entry No. to';
        }
        field(200; "Avail. Entry No. (Apply)"; Integer)
        {
            Caption = 'Apply with Avail. Entry No.';
            ToolTip = 'Specifies the Availailability Entry No. on which the apply was made.';
        }
        field(201; "Avail. Entry Date (Apply)"; Date)
        {
            Caption = 'Avail. Entry Date (Apply)';
            ToolTip = 'Specifies the Availailability Entry Date on which the apply was made.';
        }
        field(202; "Avail. Entry No. (Apply) to"; Integer)
        {
            Caption = 'Apply with Avail. Entry No. to';
            ToolTip = 'Specifies the Availailability Entry No. to on which the apply was made.';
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
