/// <summary>
/// [picking-proposal]
/// Temporary buffer table for delivery accuracy calculation statistics
/// </summary>
table 5232570 "BET FN Pick Statistics Buf"
{
    Caption = 'Picking Statistics Buffer';
    DataClassification = CustomerContent;
    TableType = Temporary;
    AllowInCustomizations = AsReadOnly;
    Access = Public;
    Extensible = true;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item number for the statistics calculation.';
        }
        field(2; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the colour code. If empty, statistics are aggregated for all colours of the item.';
        }
        field(3; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run Code';
            ToolTip = 'Specifies the size run code for the statistics calculation.';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the picking proposal document number.';
        }
        field(5; "Temp. Quantity"; Decimal)
        {
            Caption = 'Temp. Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies a temporary quantity field used for internal calculations.';
        }
        field(101; "Qty. Order"; Decimal)
        {
            Caption = 'Qty. Order';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the total ordered quantity for this item/colour/size run combination.';
        }
        field(102; "Qty. Whse. Shipment"; Decimal)
        {
            Caption = 'Qty. Whse. Shipment';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the outstanding quantity in warehouse shipments for this item/colour/size run combination.';
        }
        field(103; "Qty. Allocated"; Decimal)
        {
            Caption = 'Qty. Allocated';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the allocated quantity for this item/colour/size run combination.';
        }
        field(104; "Qty. Not Allocated"; Decimal)
        {
            Caption = 'Qty. Not Allocated';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the quantity that could not be allocated for this item/colour/size run combination.';
        }
        field(105; "Qty. Allocate 100%"; Decimal)
        {
            Caption = 'Qty. Allocate 100%';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the quantity with 100% delivery accuracy (fully deliverable) for this item/colour/size run combination.';
        }
        field(106; "Qty. Allocate Threshold Value"; Decimal)
        {
            Caption = 'Qty. Allocate Threshold Value';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the quantity with delivery accuracy equal to or greater than the threshold value for this item/colour/size run combination.';
        }
        field(107; "Threshold Value"; Decimal)
        {
            Caption = 'Threshold Value';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the threshold value (in percent) from the picking proposal header used for filtering.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Code", "Size Run Code", "Document No.")
        {
            Clustered = true;
        }
    }
}
