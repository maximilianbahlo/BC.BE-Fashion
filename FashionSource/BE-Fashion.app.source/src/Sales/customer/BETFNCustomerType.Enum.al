/// <summary>
/// Defines available Customer Types.
/// 
/// Modules: [md]
/// </summary>
enum 5079226 "BET FN Customer Type"
{
    Extensible = true;
    Access = Public;

    value(0; "Whole Sale Customer")
    {
        Caption = 'Whole Sale Customer';
    }
    value(1; "Retail Customer")
    {
        Caption = 'Retail Customer';
    }
    value(2; Agent)
    {
        Caption = 'Agent';
    }
    value(3; "Sub Agent")
    {
        Caption = 'Sub Agent';
    }
    value(4; "Licence Partner")
    {
        Caption = 'Licence Partner';
    }
    value(5; "Franchise Partner")
    {
        Caption = 'Franchise Partner';
    }
    value(6; Diverse)
    {
        Caption = 'Diverse';
    }
}