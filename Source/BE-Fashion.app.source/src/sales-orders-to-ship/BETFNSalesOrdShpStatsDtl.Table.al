/// <summary>
/// [sales-orders-to-ship]
/// Modules: 
/// </summary>
table 5079414 "BET FN Sales Ord Shp Stats Dtl"
{
    // BEDAV USC 22.07.15 Item Description: Text30 => Text50
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'SalesOrdersToShipStatiDetail';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = field("Document Type"));
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(4; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(5; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(7; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(8; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(9; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(100; "Order Quantity Total"; Decimal)
        {
            Caption = 'Order Quantity Total';
            ToolTip = 'Specifies the Order Quantity Total.';
        }
        field(102; "Quantity in Whs.Shipm."; Decimal)
        {
            Caption = 'Quantity in Whs.Shipm.';
            ToolTip = 'Specifies the Quantity in Whs.Shipm.';
        }
        field(103; "Quantity in Whs.Shipm. Packed"; Decimal)
        {
            Caption = 'Quantity in Whs.Shipm. Packed';
            ToolTip = 'Specifies the Quantity in Whs.Shipm. Packed.';
        }
        field(104; "Quantity in Whs.Shipm. To Pack"; Decimal)
        {
            Caption = 'Quantity in Whs.Shipm. To Pack';
            ToolTip = 'Specifies the Quantity in Whs.Shipm. To Pack.';
        }
        field(105; "Order Quantity not allocated"; Decimal)
        {
            Caption = 'Order Quantity not allocated';
            ToolTip = 'Specifies the Order Quantity not allocated.';
        }
        field(106; "Order Quantity Outstanding"; Decimal)
        {
            Caption = 'Order Quantity Outstanding';
            ToolTip = 'Specifies the Order Quantity Outstanding.';
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document No.", "Item No.", "Size Run", Size, Colour, "Shipment Date")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
}

