enum 5079258 "BET FN Replenishment By"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Keep on Stock Quantities")
    {
        Caption = 'Keep on Stock Quantities';
        ObsoleteState = Pending;
        ObsoleteReason = 'Wrong Name and Caption';
        ObsoleteTag = '22.0';
    }
    value(2; Sales)
    {
        Caption = 'Sales';
    }
    value(3; "Keep in Stock Quantities")
    {
        Caption = 'Keep in Stock Quantities';
    }
}