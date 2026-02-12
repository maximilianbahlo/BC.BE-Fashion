/// <summary>
/// Defines washing types.
/// 
/// Modules: [washing-labels]
/// </summary>
enum 5079219 "BET FN Washing Type"
{
    Extensible = true;
    Access = Public;

    value(0; Washing)
    {
        Caption = 'Washing';
    }

    value(1; Drying)
    {
        Caption = 'Drying';
    }

    value(2; Ironing)
    {
        Caption = 'Ironing';
    }

    value(3; "Dry Cleaning")
    {
        Caption = 'Dry Cleaning';
    }

    value(4; Bleaching)
    {
        Caption = 'Bleaching';
    }

    value(5; Misc)
    {
        Caption = 'Misc';
    }
}
