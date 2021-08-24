/// <summary>
/// Used to describe the source type of price lists.
/// [cronus-object-functions]
/// Modules: [fn-core] [price-calculation] [core-data-creation] [edi] [price-management] [calculation] [retail-action]
/// </summary>
enum 5079206 "BET FN Price List Source Type"
{
    // SKe 24.08.2021 - #15228 added calculation.

    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    // [edi]
    value(1; "IN PRICAT")
    {
        Caption = 'IN PRICAT';
    }
    // [core-data-creation]
    value(2; "Purchase Order")
    {
        Caption = 'Purchase Order';
    }
    // [price-management]
    value(3; "Price Management")
    {
        Caption = 'Price Management';
    }
    // [retail-action]
    value(4; "Retail Action")
    {
        Caption = 'Retail Action';
    }
    // [calculation]
    value(5; "Calculation")
    {
        Caption = 'Calculation';
    }

}
