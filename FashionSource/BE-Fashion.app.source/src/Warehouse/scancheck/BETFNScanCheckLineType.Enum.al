/// <summary>
/// Enum_BET FN Scan Check Line Type (ID 5079264).
/// </summary>
enum 5079264 "BET FN Scan Check Line Type"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; Item)
    {
        Caption = 'Item';
    }
    value(2; Colour)
    {
        Caption = 'Colour';
    }
    value(3; Variant)
    {
        Caption = 'Variant';
    }
    value(4; SKU)
    {
        Caption = 'SKU';
    }
    value(5; Ident)
    {
        Caption = 'Ident';
    }
}