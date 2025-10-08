/// <summary>
/// [package]
/// Modules: 
/// </summary>
table 5079424 "BET FN Package Line Archive"
{

    Caption = 'Package Line Archive';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            TableRelation = "BET FN Package Header Archive";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(3; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
            Editable = false;
            TableRelation = "Warehouse Shipment Header";
            ToolTip = 'Specifies the Shipment No.';
        }
        field(4; "Shipment Line No."; Integer)
        {
            Caption = 'Shipment Line No.';
            ToolTip = 'Specifies the Shipment Line No.';
        }
        field(5; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(13; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(6; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(8; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(9; Size; Code[10])
        {
            Caption = 'Size Code';
            Editable = false;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(10; "Variant Code"; Code[20])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(11; "Sequence Size"; Integer)
        {
            Caption = 'Sequence Size';
            Editable = false;
            ToolTip = 'Specifies the Sequence Size.';
        }
        field(12; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(50; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(100; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(103; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(104; "Source Document"; Option)
        {
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
        }
        field(105; "Create from User"; Code[50])
        {
            Caption = 'Create from User';
        }
        field(106; "Create at Date"; Date)
        {
            Caption = 'Create at Date';
        }
        field(107; "Create at Time"; Time)
        {
            Caption = 'Create at Time';
        }
        field(1000; "Archived from user"; Code[50])
        {
            Caption = 'Archived from user';
            ObsoleteState = Removed;
            ObsoleteReason = '#28618 Removed - field will be removed in the future.';
            ObsoleteTag = '23.1';
        }
        field(1001; "Archived at Date"; Date)
        {
            Caption = 'Archived at Date';
            ObsoleteState = Removed;
            ObsoleteReason = '#28618 Removed - field will be removed in the future.';
            ObsoleteTag = '23.1';
        }
        field(1002; "Archived at Time"; Time)
        {
            Caption = 'Archived at Time';
            ObsoleteState = Removed;
            ObsoleteReason = '#28618 Removed - field will be removed in the future.';
            ObsoleteTag = '23.1';
        }
        field(5407507; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407508; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(5407509; "Manual Packageline"; Boolean)
        {
            Caption = 'Manual Packageline';
            ToolTip = 'Specifies the Manual Packageline.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source Subtype", "Source No.", "Source Line No.")
        {
            IncludedFields = Quantity;
        }
        key(Key3; "Shipment No.", "Shipment Line No.")
        {
            IncludedFields = Quantity;
        }
        key(Key4; "Location Code", "Create at Date")
        {
            IncludedFields = Quantity;
        }
    }

    fieldgroups
    {
    }
}

