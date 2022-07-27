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
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(2; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(6; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(7; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
        }
        field(8; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Order Quantity Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity Total';
        }
        field(102; "Quantity in Whs.Shipm."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Whs.Shipm.';
        }
        field(103; "Quantity in Whs.Shipm. Packed"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Whs.Shipm. Packed';
        }
        field(104; "Quantity in Whs.Shipm. To Pack"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Whs.Shipm. To Pack';
        }
        field(105; "Order Quantity not allocated"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity not allocated';
        }
        field(106; "Order Quantity Outstanding"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity Outstanding';
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document No.", "Item No.", "Size Run", Size, Colour, "Shipment Date")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

