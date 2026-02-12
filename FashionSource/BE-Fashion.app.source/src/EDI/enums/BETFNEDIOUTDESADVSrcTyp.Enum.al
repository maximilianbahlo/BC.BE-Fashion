enum 5079350 "BET FN EDI OUTDESADV SrcTyp."
{
    Caption = 'OUT DESADV Source Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Sales Shipment")
    {
        Caption = 'Sales Shipment';
    }
    value(2; "Posted Warehouse Shipment")
    {
        Caption = 'Posted Warehouse Shipment';
    }
    value(3; "Purchase Return Shipment")
    {
        Caption = 'Purchase Return Shipment';
    }

}