namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

enum 5618863 "Matrix Recording Type"
{
    Extensible = true;
    Access = Public;
    Caption = 'Matrix Recording Type';

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }

    value(1; "Size Run Horizontal")
    {
        Caption = 'Size Run Horizontal';
    }

    value(2; "Item Lot")
    {
        Caption = 'Item Lot';
    }

    value(3; "Size Run Vertical")
    {
        Caption = 'Size Run Vertical';
    }
}
