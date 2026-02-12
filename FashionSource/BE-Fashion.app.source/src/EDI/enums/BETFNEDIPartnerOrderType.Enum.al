enum 5079343 "BET FN EDI Partner Order Type"
{
    Caption = 'Partner Order Type';
    Extensible = true;
    Access = Public;

    value(0; Purchase)
    {
        Caption = 'Purchase';
    }
    value(1; Sale)
    {
        Caption = 'Sale';
    }
}