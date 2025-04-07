enum 5581062 "BET FN Package P. M. Line Type"
{
    Caption = 'Package Preacquisition Matrix Line Type';
    Extensible = true;
    Access = Public;

    value(0; Empty)
    {
        Caption = ' ', Locked = true;
    }

    value(1; "Order Quantity")
    {
        Caption = 'Order Quantity';
    }

    value(2; "Quantity to Pack")
    {
        Caption = 'Quantity to Pack';
    }

    value(3; "Outstanding Qty. to Pack")
    {
        Caption = 'Outstanding Qty. to Pack';
    }

    value(4; "Quantity Packed")
    {
        Caption = 'Quantity Packed';
    }

    value(5; Package)
    {
        Caption = 'Package';
    }
}