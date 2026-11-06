namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Inventory.Item;
using Microsoft.Sales.Customer;

table 5232591 "Dispo NOS Matrix"
{
    DataClassification = CustomerContent;
    Caption = 'Dispo NOS Matrix';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the field "Line No.".';
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Dispo NOS Header";
            ToolTip = 'Specifies the field "Document No.".';
        }
        field(3; "Line Type"; Enum "Dispo NOS Matrix Line Type")
        {
            Caption = 'Line Type';
            ToolTip = 'Specifies the field "Line Type".';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the field "Item No.".';
        }
        field(5; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the field "Variant Code".';
        }
        field(6; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the field "Customer No.".';
        }
        field(7; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the colour code for this planning line.';
        }
        field(8; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size Run" where("Item No." = field("Item No."), Code = field("Variant Code")));
            ToolTip = 'Specifies the size run from the item variant.';
            Editable = false;
        }
        field(9; Size; Code[10])
        {
            Caption = 'Size';
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size" where("Item No." = field("Item No."), Code = field("Variant Code")));
            ToolTip = 'Specifies the size from the item variant.';
            Editable = false;
        }
        field(10; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
            ToolTip = 'Specifies the field "Customer Name".';
            Editable = false;
        }
        field(11; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            ToolTip = 'Specifies the field "Item Description".';
            Editable = false;
        }
        field(12; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            FieldClass = FlowField;
            CalcFormula = lookup("BET FN Colour".Description where(Code = field("Colour Code")));
            ToolTip = 'Specifies the field "Colour Description".';
            Editable = false;
        }
        field(13; "Item No 2"; Code[20])
        {
            Caption = 'Item No 2';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."No. 2" where("No." = field("Item No.")));
            ToolTip = 'Specifies the field "Item No 2".';
            Editable = false;
        }
        field(14; "Sort Size Run"; Code[10])
        {
            Caption = 'Sort Size Run';
            ToolTip = 'Specifies the size run used to sort matrix rows.';
        }
        field(15; "Sort Size Sequence"; Integer)
        {
            Caption = 'Sort Size Sequence';
            ToolTip = 'Specifies the size sequence used to sort matrix rows within a size run.';
        }
    }

    keys
    {
        key(PK; "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Colour Code", "Sort Size Run", "Sort Size Sequence", "Variant Code", "Line No.")
        {
        }
    }
}
