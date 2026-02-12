enum 5079328 "BET FN EDI OUT Processing Type"
{
    Caption = 'OUT Processing Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }

    value(1; "Sales Order Release")
    {
        Caption = 'Sales Order Release';
    }

    value(2; "Whse. Shipment Creation")
    {
        Caption = 'Whse. Shipment Creation';
    }

    value(3; "Whse. Shipment Post")
    {
        Caption = 'Whse. Shipment Post';
    }

    value(4; "Manual")
    {
        Caption = 'Manual';
    }
    value(5; "Purchase Order Release")
    {
        Caption = 'Purchase Order Release';
    }
}