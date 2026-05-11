enum 5079286 "BET FN Price Reduction Method"
{
    Extensible = true;
    Caption = 'Price Reduction Method';
    Access = Public;

    // "New Gross Sales Price","Reduction %","Reduction Amount"
    value(0; "New Gross Sales Price")
    {
        Caption = 'New Gross Sales Price';
    }

    value(1; "Reduction %")
    {
        Caption = 'Reduction %';
    }

    value(2; "Reduction Amount")
    {
        Caption = 'Reduction Amount';
    }
}