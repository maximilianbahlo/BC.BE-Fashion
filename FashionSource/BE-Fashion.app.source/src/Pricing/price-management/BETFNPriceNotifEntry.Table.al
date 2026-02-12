/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079319 "BET FN Price Notif. Entry"
{
    Caption = 'Price Notification Entry';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Price Notif. Entries";
    DrillDownPageId = "BET FN Price Notif. Entries";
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
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Price Mgt Header";
            ToolTip = 'Specifies the Document No.';
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(5; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(6; "Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Location Name.';
        }
        field(7; Inventory; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Inventory.';
        }
        field(8; "Transfer Inventory"; Decimal)
        {
            BlankZero = true;
            Caption = 'Transfer Inventory';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Transfer Inventory.';
        }
        field(9; "Current Gross Sales Price"; Decimal)
        {
            Caption = 'Current Gross Sales Price';
            ToolTip = 'Specifies the Current Gross Sales Price.';
        }
        field(10; "New Gross Sales Price"; Decimal)
        {
            Caption = 'New Gross Sales Price';
            ToolTip = 'Specifies the New Gross Sales Price.';
        }
        field(11; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("Colour Code")));
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; Status; Enum "BET FN Price Mgt Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the Status.';
        }
        field(13; "Reduction Date"; Date)
        {
            Caption = 'Reduction Date';
            ToolTip = 'Specifies the Reduction Date.';
        }
        field(14; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."No. 2" where("No." = field("Item No.")));
            Editable = false;
        }
        field(15; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Location Code", "Item No.", "Colour Code", Status)
        {
        }
    }
}