namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;

table 5241087 "WR Transfer Line"
{
    Access = Public;
    DataClassification = CustomerContent;
    DataPerCompany = true;
    Caption = 'WR Transfer Line';
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the value of the Document No. field.';
            TableRelation = "WR Transfer Header"."No.";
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
        field(4; "From Location ID"; Guid)
        {
            Caption = 'From Location ID';
            ToolTip = 'Specifies the Id of the location the item needs to be transferred from.';
        }
        field(5; "To Location ID"; Guid)
        {
            Caption = 'To Location ID';
            ToolTip = 'Specifies the Id of the location the item needs to be transferred to.';
        }
        field(6; "Stock Keeping Unit ID"; Guid)
        {
            Caption = 'Stock Keeping Unit ID';
            ToolTip = 'Specifies the Id of the stock keeping unit.';
        }
        field(7; "Reference ID"; Text[100])
        {
            Caption = 'Reference ID';
            ToolTip = 'Specifies the Id of the transfer from WAIR system.';
        }
        field(8; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity that is recommended to transfer.';
            AutoFormatType = 0;
            AutoFormatExpression = '';
        }
        field(1000; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document has an error.';
        }
        field(1001; "From Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            ToolTip = 'Specifies the value of the From Location Code field.';
            TableRelation = Location.Code;
        }
        field(1002; "To Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            ToolTip = 'Specifies the value of the To Location Code field.';
            TableRelation = Location.Code;
        }
        field(1003; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the value of the Item Number field.';
            TableRelation = "Item"."No.";
        }
        field(1004; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            ToolTip = 'Specifies the value of the Variant Code field.';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(1005; "Transferred to Restacking"; Boolean)
        {
            Caption = 'Transferred to Restacking';
            ToolTip = 'Specifies if the transfer line has been transferred to Restacking.';
        }
        field(1006; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the value of the Item Description field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
        }
        field(1007; "From Location Name"; Text[100])
        {
            Caption = 'From Location Name';
            ToolTip = 'Specifies the value of the From Location Name field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Location.Name where("Code" = field("From Location Code")));
        }
        field(1008; "To Location Name"; Text[100])
        {
            Caption = 'To Location Name';
            ToolTip = 'Specifies the value of the To Location Name field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Location.Name where("Code" = field("To Location Code")));
        }
        field(1009; "Colour Code"; Code[35])
        {
            Caption = 'Colour';
            ToolTip = 'Specifies the value of the Colour field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Colour" where(Code = field("Variant Code"), "Item No." = field("Item No.")));
        }
        field(1010; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run';
            ToolTip = 'Specifies the value of the Size Run field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size Run" where(Code = field("Variant Code"), "Item No." = field("Item No.")));
        }
        field(1011; "Size Code"; Code[10])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the value of the Size field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size" where(Code = field("Variant Code"), "Item No." = field("Item No.")));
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