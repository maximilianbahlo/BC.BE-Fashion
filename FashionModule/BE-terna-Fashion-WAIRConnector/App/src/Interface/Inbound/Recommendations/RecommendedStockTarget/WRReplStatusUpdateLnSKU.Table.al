namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;

/// <summary>
/// The "WR Repl. Status Update Ln SKU" table is used to store the SKU information for Status Updates to the replenishment received from the WAIR integration.
/// </summary>
table 5241094 "WR Repl. Status Update Ln SKU"
{
    Access = Public;
    Caption = 'WR Repl Status Update Line SKU';
    DataClassification = CustomerContent;
    DataPerCompany = true;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DrillDownPageId = "WR Repl. Status Update SKUs";
    LookupPageId = "WR Repl. Status Update SKUs";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the value of the Document No. field.';
            TableRelation = "WR Repl. Status Update Hdr"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the value of the Line No. field.';
        }
        field(3; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the value of the Entry No. field.';
        }
        field(4; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            ToolTip = 'Specifies if the line should be ignored during processing.';
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the value of the Location Code field.';
            TableRelation = Location.Code;
        }
        field(6; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the value of the Item No. field.';
            TableRelation = Item."No.";
        }
        field(7; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            ToolTip = 'Specifies the value of the Variant Code field.';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(8; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the entry has an error.';
        }
        field(9; "To Process"; Boolean)
        {
            Caption = 'To Process';
            ToolTip = 'Specifies if the entry should be processed.';
        }
        field(10; "Colour Code"; Code[35])
        {
            Caption = 'Colour';
            ToolTip = 'Specifies the value of the Colour field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Colour" where(Code = field("Variant Code"), "Item No." = field("Item No.")));
        }
        field(11; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run';
            ToolTip = 'Specifies the value of the Size Run field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size Run" where(Code = field("Variant Code"), "Item No." = field("Item No.")));
        }
        field(12; "Size Code"; Code[10])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the value of the Size field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size" where(Code = field("Variant Code"), "Item No." = field("Item No.")));
        }
        field(1001; "Style Id"; Text[250])
        {
            Caption = 'Style Id';
            ToolTip = 'Specifies the Id of the style.';
        }
        field(1002; "Location Id"; Text[250])
        {
            Caption = 'Location Id';
            ToolTip = 'Specifies the Id of the location.';
        }
        field(1003; "Sku Id"; Text[250])
        {
            Caption = 'Sku Id';
            ToolTip = 'Specifies the Id of the SKU.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Entry No.")
        {
            Clustered = true;
        }
    }
}