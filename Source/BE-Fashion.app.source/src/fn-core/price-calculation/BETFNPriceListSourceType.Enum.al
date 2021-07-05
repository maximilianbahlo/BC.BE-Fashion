/// <summary>
/// Used to describe the source type of price lists.
/// [cronus-object-functions]
/// Modules: [fn-core] [price-calculation]
/// </summary>
enum 5079206 "BET FN Price List Source Type"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "IN PRICAT")
    {
        Caption = 'IN PRICAT';
    }
    value(2; "Purchase Order")
    {
        Caption = 'Purchase Order';
    }
    value(3; "Price Management")
    {
        Caption = 'Price Management';
    }
    value(4; "Retail Action")
    {
        Caption = 'Retail Action';
    }

}
