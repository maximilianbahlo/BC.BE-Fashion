enum 5079356 "BET FN Barcode Scan Source"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; GTIN)
    {
        Caption = 'GTIN', Locked = true;
    }
    value(2; "Identification Card")
    {
        Caption = 'Identification Card';
    }
    value(3; "Item Reference")
    {
        Caption = 'Item Reference';
    }
    value(4; "Item Identifier")
    {
        Caption = 'Item Identifier';
    }
    value(5; "Warehouse Receipt Package Header")
    {
        Caption = 'Warehouse Receipt Package Header';
    }
}