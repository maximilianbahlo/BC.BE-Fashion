enum 5079332 "BET FN EDI OUT INVRPT Type"
{
    Caption = 'OUT INVRPT Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Transfer")
    {
        Caption = 'Transfer';
    }
    value(2; "Inventory")
    {
        Caption = 'Inventory';
    }
    value(3; "Adjustment")
    {
        Caption = 'Adjustment';
    }
}