enum 5079333 "BET FN EDI SLSRPT Proc. Type"
{
    Caption = 'BET FN EDI SLSRPT Process Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Statistic only")
    {
        Caption = 'Statistic only';
    }
    value(2; "Shipment")
    {
        Caption = 'Shipment';
    }
    value(3; "Shipment and Invoice")
    {
        Caption = 'Shipment and Invoice';
    }
    value(4; "Item Posting only")
    {
        Caption = 'Item Posting only';
    }
}