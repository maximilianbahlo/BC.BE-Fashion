/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
table 5079294 "BET FN Trans Order Rejection"
{
    Caption = 'Transfer Order Rejection';
    DataClassification = CustomerContent;
    DrillDownPageId = "BET FN Trans Order Rejections";
    LookupPageId = "BET FN Trans Order Rejections";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            ToolTip = 'Specifies the value of the Entry No. field.';
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the value of the Location Code field.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the value of the Item No. field.';
        }
        field(5; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the value of the Variant Code field.';
        }
        field(9; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the value of the Document No. field.';
        }
        field(10; "Item No. 2"; Code[20])
        {
            CalcFormula = lookup(Item."No. 2" where("No." = field("Item No.")));
            Caption = 'Item No. 2';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Item No. 2 field.';
        }
        field(11; "Colour Code"; Code[35])
        {
            CalcFormula = lookup("Item Variant"."BET FN Colour" where("Item No." = field("Item No."),
                                                              Code = field("Variant Code")));
            Caption = 'Colour Code';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Colour Code field.';
        }
        field(12; "Size Run"; Code[10])
        {
            CalcFormula = lookup("Item Variant"."BET FN Size Run" where("Item No." = field("Item No."),
                                                                  Code = field("Variant Code")));
            Caption = 'Size Run';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Size Run field.';
        }
        field(13; Size; Code[10])
        {
            CalcFormula = lookup("Item Variant"."BET FN Size" where("Item No." = field("Item No."),
                                                            Code = field("Variant Code")));
            Caption = 'Size';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Size field.';
        }
        field(15; "Source Document Type"; Enum "BET FN Trans Order Source Type")
        {
            Caption = 'Herkunftsbelegart';
            ToolTip = 'Specifies the value of the Herkunftsbelegart field.';
        }
        field(16; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the value of the Source No. field.';
        }
        field(17; "Cancel Reason Code"; Code[10])
        {
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the value of the Cancel Reason Code field.';
        }
        field(18; Exlude; Boolean)
        {
            Caption = 'Exlude';
            ToolTip = 'Indicates whether a rejection should not be taken into account in the algorithm that finds the next transfer-from location.';
        }
        field(19; Quantity; Decimal)
        {
            Caption = 'Quantity';
            MinValue = 0;
            ToolTip = 'Specifies the value of the Quantity field.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
        }
        key(Key2; "Document No.")
        {
        }
        key(Key3; "Item No.", "Variant Code", "Location Code")
        {
        }
    }

    fieldgroups
    {
    }
}
