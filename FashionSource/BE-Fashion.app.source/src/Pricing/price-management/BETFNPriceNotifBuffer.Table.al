/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079334 "BET FN Price Notif. Buffer"
{
    Caption = 'Price Notification Entry';
    DataClassification = CustomerContent;
    TableType = Temporary;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Price Mgt Header";
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(5; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(6; Inventory; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Inventory.';
        }
        field(7; "Transfer Inventory"; Decimal)
        {
            BlankZero = true;
            Caption = 'Transfer Inventory';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Transfer Inventory.';
        }
        field(8; "Current Gross Sales Price"; Decimal)
        {
            Caption = 'Current Gross Sales Price';
            ToolTip = 'Specifies the Current Gross Sales Price.';
        }
        field(9; "New Gross Sales Price"; Decimal)
        {
            Caption = 'New Gross Sales Price';
            ToolTip = 'Specifies the New Gross Sales Price.';
        }
        field(10; Status; Enum "BET FN Price Mgt Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the Status.';
        }
        field(11; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(12; "Line Type"; Enum "BET FN Price Mgt Line Type")
        {
            Caption = 'Line Type';
            ToolTip = 'Specifies the Line Type.';
        }
        field(13; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Location Name.';
        }
        field(14; "Source Entry No."; Integer)
        {
            Caption = 'Source Entry No.';
        }
        field(15; "Item No. 2"; Code[20])
        {
            CalcFormula = lookup(Item."No. 2" where("No." = field("Item No.")));
            Caption = 'No. 2';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(16; "Reduction Date"; Date)
        {
            Caption = 'Reduction Date';
            ToolTip = 'Specifies the Reduction Date.';
        }
        field(17; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the identifier for the line: Location Code, Document No., or Item No. depending on the Line Type.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }
}

