namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;

table 5241084 "WR Stock Target Line"
{
    Access = Public;
    Caption = 'WR Stock Target Line';
    DataClassification = CustomerContent;
    DataPerCompany = true;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the value of the Document No. field.';
            TableRelation = "WR Stock Target Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the value of the Line No. field.';
        }
        field(3; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            ToolTip = 'Specifies if the line should be ignored during processing.';
        }
        field(4; "Location ID"; Guid)
        {
            Caption = 'Location ID';
            ToolTip = 'Specifies the value of the Location ID field.';
        }
        field(5; "Stock Keeping Unit ID"; Guid)
        {
            Caption = 'Stock Keeping Unit ID';
            ToolTip = 'Specifies the value of the Stock Keeping Unit ID field.';
        }
        field(6; "Forecast Date"; DateTime)
        {
            Caption = 'Forecast Date';
            ToolTip = 'Specifies the value of the Forecast Date field.';
        }
        field(7; "Target Quantity"; Decimal)
        {
            Caption = 'Target Quantity';
            ToolTip = 'Specifies the value of the Target Quantity field.';
            AutoFormatType = 0;
            AutoFormatExpression = '';
        }
        field(1000; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document has an error.';
        }
        field(1001; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the value of the Location Code field.';
            TableRelation = Location.Code;
        }
        field(1002; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            ToolTip = 'Specifies the value of the Variant Code field.';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(1003; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the value of the Item No. field.';
            TableRelation = "Item"."No.";
        }
        field(1004; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the value of the Item Description field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
        }
        field(1005; "Location Name"; Text[100])
        {
            Caption = 'Location Name';
            ToolTip = 'Specifies the value of the Location Name field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Location.Name where("Code" = field("Location Code")));
        }
        field(1006; "Colour Code"; Code[35])
        {
            Caption = 'Colour';
            ToolTip = 'Specifies the value of the Colour field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Colour" where(Code = field("Variant Code"), "Item No." = field("Item No.")));
        }
        field(1007; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run';
            ToolTip = 'Specifies the value of the Size Run field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size Run" where(Code = field("Variant Code"), "Item No." = field("Item No.")));
        }
        field(1008; "Size Code"; Code[10])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the value of the Size field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size" where(Code = field("Variant Code"), "Item No." = field("Item No.")));
        }
        field(1009; "Error Text"; Text[2048])
        {
            Caption = 'Error Text';
            ToolTip = 'Specifies the value of the Error Text field.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

}