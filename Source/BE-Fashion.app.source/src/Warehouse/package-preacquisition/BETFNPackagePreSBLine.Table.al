table 5581072 "BET FN Package Pre. S. B. Line"
{
    Caption = 'Package Preacquisition Scan Buffer Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }

        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the item no. of the scanned item.';
        }

        field(3; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the item no. 2 of the scanned item.';
        }

        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the variant code of the scanned item.';
        }

        field(5; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the colour of the scanned item.';
        }

        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the size run of the scanned item.';
        }

        field(7; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the size of the scanned item.';
        }

        field(8; "EAN Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"));
            ToolTip = 'Specifies the EAN Code of the scanned item.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }

        field(10; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the GTIN Code of the scanned item.';
        }

        field(9; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how often the item was scanned.';
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }
    }
}