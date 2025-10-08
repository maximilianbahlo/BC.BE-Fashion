/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232717 "BET FN Picking Prpsl Ln Arch"
{

    Caption = 'Picking Proposal Line Archive';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Picking Proposal Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(6; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(7; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by "BET FN GTIN Code", switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(8; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference" where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(16; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(17; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(19; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(20; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(21; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(22; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(23; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(24; "Source Document"; Option)
        {
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
        }
        field(25; "Source Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Source Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(26; "Outst. Qty. in Whse. Shipment"; Decimal)
        {
            BlankZero = true;
            Caption = 'Outst. Qty. in Whse. Shipment';
            DecimalPlaces = 0 : 5;
        }
        field(27; "Qty. not allocated"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. not allocated';
            DecimalPlaces = 0 : 5;
        }
        field(28; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
        }
        field(29; "Ship-to Country/Region Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(30; "Sell-to Customer Name"; Text[50])
        {
            Caption = 'Sell-to Customer Name';
        }
        field(31; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            Editable = false;
        }
        field(32; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
        }
        field(33; Finished; Boolean)
        {
            Caption = 'Finished';
            Editable = false;
        }
        field(35; "Order Date"; Date)
        {
            Caption = 'Sales Order Date';
        }
        field(36; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(1000; "To Delete"; Boolean)
        {
            Caption = 'To Delete';
        }
        field(1001; "To Show"; Boolean)
        {
            Caption = 'To Show';
        }
        field(1002; "To Process"; Boolean)
        {
            Caption = 'To Process';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code", "Location Code", Finished)
        {
            IncludedFields = Quantity;
        }
        key(Key3; "Source No.", "Source Line No.", "Source Type", "Source Subtype")
        {
            IncludedFields = Quantity;
        }
        key(Key4; "Document No.", "To Process", "Item No.")
        {
        }
        key(Key5; "Document No.", "To Delete")
        {
        }
    }

    fieldgroups
    {
    }
}

