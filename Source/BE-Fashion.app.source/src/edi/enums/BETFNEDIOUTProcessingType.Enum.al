enum 5079328 "BET FN EDI OUT Processing Type"
{
    Extensible = true;
    Caption = 'EDI OUT Processing Type';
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
}