enum 5079337 "BET FN EDI Source Part. Type"
{
    Caption = 'BET FN EDI Source Part. Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; Vendor)
    {
        Caption = 'Vendor';
    }
    value(2; Customer)
    {
        Caption = 'Customer';
    }
    value(3; Location)
    {
        Caption = 'Location';
    }
    value(4; "Ship-to Address")
    {
        Caption = 'Ship-to Address';
    }
    value(5; "Own ILN")
    {
        Caption = 'Own ILN';
    }
    value(6; "Bill-to Address")
    {
        Caption = 'Bill-to Address';
        ObsoleteState = Pending;
        ObsoleteReason = '#37690 Pending - not used in the product';
        ObsoleteTag = '25.5';
    }

}