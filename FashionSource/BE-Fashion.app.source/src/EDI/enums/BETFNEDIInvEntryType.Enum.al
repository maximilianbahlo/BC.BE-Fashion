enum 5079349 "BET FN EDI Inv. Entry Type"
{
    Caption = 'EDI Inventory Entry Type';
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

    value(2; "PositiveAdj")
    {
        Caption = 'Positive Adjustment';
    }

    value(3; "NegativeAdj")
    {
        Caption = 'Negative Adjustment';
    }
}