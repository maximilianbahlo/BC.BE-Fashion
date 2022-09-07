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

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(3; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(4; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(9; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(10; "Item No. 2"; Code[20])
        {
            CalcFormula = lookup(Item."No. 2" where("No." = field("Item No.")));
            Caption = 'Item No. 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Colour Code"; Code[35])
        {
            CalcFormula = lookup("Item Variant"."BET FN Colour" where("Item No." = field("Item No."),
                                                              Code = field("Variant Code")));
            Caption = 'Colour Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Size Run"; Code[10])
        {
            CalcFormula = lookup("Item Variant"."BET FN Size Run" where("Item No." = field("Item No."),
                                                                  Code = field("Variant Code")));
            Caption = 'Size Run';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; Size; Code[10])
        {
            CalcFormula = lookup("Item Variant"."BET FN Size" where("Item No." = field("Item No."),
                                                            Code = field("Variant Code")));
            Caption = 'Size';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Source Document Type"; Enum "BET FN Trans Order Source Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Herkunftsbelegart';
        }
        field(16; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(17; "Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
        }
        field(18; "Exlude"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Exlude';
        }
        field(19; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            MinValue = 0;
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
